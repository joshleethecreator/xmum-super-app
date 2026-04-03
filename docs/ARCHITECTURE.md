# Architecture Overview

## Purpose / Scope

This document defines the target architecture for XMUM Super App and the boundaries needed to keep delivery fast as modules grow.

It covers:

- Flutter super app structure (shell, shared packages, feature modules).
- Backend shape (modular monolith with explicit domain boundaries).
- API and event contracts between domains.
- Operational concerns: security, observability, quality gates, and evolution.

It does not cover:

- Full endpoint-level API specs (maintained in module docs and API references).
- UI copy/details or product requirements (maintained in module PRDs).
- Runbook-level deployment commands (maintained in operations documentation).

System boundary:

- Mobile app client (Flutter super app).
- Backend HTTP API.
- Async worker process.
- Supporting infrastructure (database, optional cache, object storage, observability stack).

---

## Context and Constraints

- Initial target is campus-scale adoption with a small contributor team.
- Early priority is speed and maintainability over distributed-system complexity.
- Backend follows [ADR 0001](ADR/0001-modular-monolith-first.md): modular monolith first.
- Client structure follows [ADR 0002](ADR/0002-flutter-client-modules-and-api-boundaries.md): thin shell plus feature modules.
- Documentation layout follows [ADR 0003](ADR/0003-module-centric-docs-layout.md): module-centric docs with cross-cutting docs at root.

Constraints and expectations:

- Timeline favors incremental delivery and low operational overhead.
- Budget assumes cost-aware infra (single API + worker before service split).
- Compliance/privacy expectations are campus-focused, with extra care for anonymous confession and location data.

Assumptions that may change:

- Moderator tooling may remain API-first or move to dedicated admin surfaces.
- Drivers may be a role under student identities rather than a separate identity model.
- Concrete latency/SLA targets will tighten when real traffic is measured.

---

## Architecture Principles

- Modularity over convenience: each capability has a clear owner.
- Clear ownership: each domain owns its business logic and primary data.
- Low coupling: no lateral feature imports in frontend, no hidden cross-domain data access in backend.
- High cohesion: related use cases, models, and tests stay in the same module.
- Evolvability: stable contracts now so extraction later is mostly deployment work.
- Controlled integration points: shell and platform layers are explicit extension points.

Primary changeability rule:

- Feature teams should change one module most of the time; framework-level edits should be limited to predefined extension points (route registration, DI wiring, shared contracts).

---

## System Overview

High-level component model:

- `xmum_app` shell bootstraps app, environment, routing, and DI.
- Shared packages provide core runtime concerns and UI system.
- Feature modules implement business flows (auth, confession, campus driver, notifications).
- One backend API process hosts all domains in a modular monolith.
- One async worker handles retryable/long-running jobs.
- Shared infrastructure supports persistent data, media, cache, and telemetry.

```mermaid
flowchart LR
  MobileClient["FlutterSuperApp(xmum_app)"] --> ApiService["BackendAPI(ModularMonolith)"]
  ApiService --> PrimaryDb["PrimaryDatabase(Relational)"]
  ApiService --> QueueOutbox["QueueOrOutbox"]
  QueueOutbox --> Worker["AsyncWorker"]
  Worker --> PushProvider["PushOrEmailProvider"]
  ApiService --> ObjectStorage["ObjectStorage(Private)"]
  ApiService --> Cache["Redis(Optional)"]
  MobileClient --> Observability["RequestIdAndTelemetry"]
  ApiService --> Observability
  Worker --> Observability
```

---

## Frontend Architecture (Super App)

### Module structure

Intended package graph:

```text
xmum_app (shell: bootstrap, flavors, root router, DI composition)
  ├── packages/design_system
  ├── packages/core
  ├── packages/feature_auth
  ├── packages/feature_confession
  ├── packages/feature_campus_driver
  └── packages/feature_notifications
```

Responsibilities:

- `xmum_app` shell owns app bootstrap, `MaterialApp`, flavor/environment wiring, global route registration, and dependency composition.
- `core` owns HTTP client, error mapping, shared DTO primitives/contracts, auth/session interfaces, and request metadata behavior.
- `design_system` owns tokens and reusable presentation components only.
- `feature_*` modules own screens, state, use cases, and feature repositories using `core` interfaces.

### Dependency rules

- Allowed: `feature_* -> core`, `feature_* -> design_system`.
- Forbidden: `feature_a -> feature_b`.
- Forbidden: `core -> any feature_*`.
- Forbidden: business logic in `design_system`.

### Routing and DI ownership

- Single router owner in shell defines the authoritative route table.
- Features expose route builders/constants consumed by shell.
- Shell composes and injects shared dependencies into feature entry points.
- Deep links and push navigation targets resolve through the same root routing layer.

---

## Backend Architecture

Backend runs as a modular monolith per [ADR 0001](ADR/0001-modular-monolith-first.md), with module boundaries aligned to capabilities:

- Auth/User
- Confession
- Campus Driver
- Notifications

### Domain responsibilities and ownership boundaries

| Domain | Owns | Must not own |
| ------ | ---- | ------------- |
| Auth/User | identities, credentials, sessions, roles, device-token registration | confession moderation logic, trip lifecycle logic |
| Confession | posts, categories/threads, moderation state, policy audit trail | user credential data, notification delivery internals |
| Campus Driver | ride requests, assignment/trip lifecycle, trip status transitions | confession content rules, notification template ownership |
| Notifications | templates, channel preferences, delivery scheduling/retries | trip/confession business decisions |

Boundary rule:

- Domains reference shared IDs and explicit contracts, not direct ownership of another domain's internal tables or internal services.

---

## Data Ownership and Storage

- Primary relational database is used for core business data.
- Each table/aggregate has one clear owning domain.
- Cross-domain reads should happen through contracts/APIs/events, not ad-hoc joins into another domain's internals.
- Optional Redis may be used for caching, rate limiting, and ephemeral coordination with documented key ownership.
- Object storage handles media (for example confession attachments) using private buckets and controlled access (presigned URLs or mediated access).
- Data retention must be explicit for sensitive datasets, especially location and moderation-related artifacts.

---

## API and Contract Conventions

- Public API is versioned REST JSON (for example `/v1` path prefix or equivalent agreed strategy).
- Request and response models use explicit DTOs with stable field semantics.
- Errors use a stable machine-readable structure (`code`, `message`, optional `details`).
- Correlation/request ID is accepted from client and propagated through API and worker paths.

Backward compatibility policy:

- Non-breaking additive changes are preferred.
- Breaking changes require version bump or explicit migration path.
- Contract changes should be documented in module docs and/or ADR when architectural impact exists.

---

## Cross-Module Communication

Preferred communication model:

- Synchronous calls for request-time checks that require immediate decisions.
- Asynchronous events/jobs for fan-out, retries, notifications, and long-running processing.

Initial contract examples:

- Auth provides role/session validation to other domains.
- Confession publishes moderation outcomes for notification processing.
- Campus Driver publishes trip state changes for user notifications.
- Campus Driver validates driver eligibility through Auth contracts.

Reliability rules:

- Async consumers are idempotent.
- Retries are safe by design (deduplication keys or idempotent handlers).
- Event payloads are version-aware and avoid leaking private internals.

---

## Security and Privacy

- Trust boundary is mobile client to API; production traffic uses TLS.
- Authorization is role- and policy-based, centered in explicit domain checks.
- Sensitive data classification and handling must be documented per module.

Special handling:

- Anonymous confession: prevent identity leakage via logs, traces, and unintended joins; limit access to moderation metadata.
- Campus driver location: minimize collection frequency, enforce retention limits, and keep permission UX aligned with platform guidance.

---

## Observability and Operations

Observability baseline:

- Structured logs with domain/module context.
- End-to-end request correlation IDs (client, API, worker).
- Metrics for latency, error rates, queue depth, and key business flow health.
- Alerts on sustained error/latency regressions and failed background jobs.

Operational model:

- One API process for synchronous domain traffic.
- One worker process for queued/scheduled asynchronous tasks.
- Shared deploy/version tracking so API-worker compatibility is controlled.

---

## Quality Strategy

Testing strategy:

- Unit tests for domain logic, repositories, and parsers.
- Widget tests for critical UI flows per feature module.
- Integration tests for key end-to-end scenarios.
- End-to-end smoke checks for release confidence.

CI quality gates (minimum):

- Static analysis (`dart analyze` and backend lint/type checks as applicable).
- Automated tests (`dart test` and backend test suites).
- Build verification for releasable artifacts (app builds and backend build/image).

---

## Change Workflow / Extensibility

Goal: adding or changing a feature should mainly touch one feature module plus explicit shell integration points.

### New feature module workflow

1. Create `feature_<domain>` module/package aligned to a business capability.
2. Implement screens/state/use-cases/repos inside that module.
3. Add/extend API contracts in domain-owned backend module.
4. Register routes in shell root router.
5. Wire dependencies in shell DI composition.
6. Add module-level tests and contract tests.
7. Update module docs under `docs/modules/<module-name>/`.

### Expected change boundaries

- Typical feature change: `feature_*` + tests + module docs.
- Shell change is acceptable only for route/DI/feature registration.
- Changes to `core` or shared architecture contracts require broader review because they affect multiple modules.

---

## ADRs and Decision Log

Architecture decisions must stay traceable:

- ADR directory and process: [docs/ADR/README.md](ADR/README.md)
- Existing ADRs:
  - [ADR 0001: Start with Modular Monolith](ADR/0001-modular-monolith-first.md)
  - [ADR 0002: Flutter client modules and API boundaries](ADR/0002-flutter-client-modules-and-api-boundaries.md)
  - [ADR 0003: Module-centric documentation layout](ADR/0003-module-centric-docs-layout.md)
- Decision index: [docs/DECISION_LOG.md](DECISION_LOG.md)

Rule:

- Major architecture changes require a new ADR and corresponding decision-log update.

---

## Evolution Path

Default strategy:

- Keep modular monolith while scale and team size remain manageable.
- Optimize boundaries and contracts before introducing distributed complexity.

Extract services only when triggers are proven:

- Team ownership friction: independent teams blocked by shared release/deploy cadence.
- Load profile: specific domains exceed scaling limits of current process model.
- Reliability isolation: failures in one domain repeatedly impact others.
- Operational need: independent scaling/security/compliance boundaries are required.

When extraction happens:

- Preserve existing API/event contracts first.
- Move one domain at a time behind stable interfaces.
- Treat extraction as deployment/runtime evolution, not business-logic rewrite.
