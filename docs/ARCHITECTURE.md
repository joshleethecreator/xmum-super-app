# Architecture Overview

## Context and constraints

- Initial audience is **campus scale** with a **small contributor team**.
- Backend follows [ADR 0001](ADR/0001-modular-monolith-first.md): **modular monolith** first, with clear domain boundaries.
- Client is a **Flutter super app**; feature boundaries should mirror capabilities, not every screen file.

Further client-structure decisions are recorded in [ADR 0002](ADR/0002-flutter-client-modules-and-api-boundaries.md).

---

## Personas and non-functional requirements

These inform module boundaries and operational choices more than folder layout alone.

### Personas

| Persona | Description | Primary flows |
| ------- | ----------- | ------------- |
| **Student** | End user of campus features | Auth, confession (read/post), campus driver (request ride, track trip), notification preferences |
| **Moderator** | Reviews confession content | Queue, approve/reject, policy enforcement; may use dedicated tools or role-gated in-app surfaces later |
| **Driver** | Fulfills campus driver trips | Accept/decline, navigation to pickup/dropoff, status updates |

Assumptions are revisable: moderator workflows might stay API-first with a separate admin UI; drivers might be a subset of students with a **driver** role.

### Non-functional requirements (initial)

| Area | Expectation |
| ---- | ----------- |
| **Availability** | Best-effort high availability for API; campus use tolerates short maintenance windows early on |
| **Latency** | Campus driver status and ride flows should feel responsive; target interactive API responses on the order of hundreds of ms under normal load (not a hard SLA until measured) |
| **Confession moderation** | Moderation queue processed within a **best-effort** SLA; define concrete targets when moderation volume is known |
| **Privacy / data residency** | Campus-focused deployment; **anonymous confession** requires a deliberate threat model (logging, metadata, correlation with auth — see Security section) |
| **Observability** | Correlation ID from client through API (and worker) for debugging; structured logs per domain where practical |

---

## Frontend (Flutter)

### Module layout and package graph

Packages are **logical boundaries**; the repository may start as a single app and split into packages as features stabilize.

Intended dependency direction (no cycles: features must not depend on each other):

```text
xmum_app (shell: bootstrap, flavors, root router registration)
  ├── packages/design_system   (tokens, shared widgets — no business logic)
  ├── packages/core            (ApiClient, env, DTOs, auth session interfaces)
  ├── packages/feature_auth
  ├── packages/feature_confession
  ├── packages/feature_campus_driver
  └── packages/feature_notifications
```

- **Shell (`xmum_app`)** owns `MaterialApp` / theme wiring, **environment flavors** (dev/staging/prod base URLs), and registration of **routes** that delegate into feature libraries.
- **`core`** implements HTTP, error mapping, and optional **token refresh / 401** handling; features depend on abstractions (`AuthRepository`, `ApiClient`) provided at the shell.
- **`design_system`** holds visual tokens and reusable UI; it does not call the network.
- **Feature packages** own their screens, local state, and feature-specific repositories that use `core` types.

Forbidden: `feature_confession` importing `feature_campus_driver` (or vice versa); `core` importing any `feature_*`.

### Navigation and dependency injection

- **Navigation:** A **single** router owner in the shell (e.g. `go_router` or equivalent) defines the full route table; features expose **route builders** or named route constants consumed by the shell. Deep links and push notification targets map into the same table.
- **Dependency injection:** Shell composes providers (e.g. Riverpod / Provider / `get_it` — choice is implementation detail) and passes **shared** services into feature entry points. Features receive `ApiClient` and session contracts from `core`, not from sibling features.

### Client build and quality

- **CI:** `dart analyze`, `dart test`, and release builds (`apk` / `ipa` or store pipelines) on agreed branches.
- **Testing:** Unit tests for repositories and parsers; widget tests for critical flows per feature; integration tests used sparingly for end-to-end smoke.

---

## Backend (modular monolith)

Domains align with [ADR 0001](ADR/0001-modular-monolith-first.md). Boundaries reflect **capabilities**, not mobile screens.

### Owned data and responsibilities

| Domain | Owns (data / responsibility) | Public-facing role |
| ------ | ---------------------------- | ------------------ |
| **Auth / User** | Identities, credentials, sessions, roles, device tokens for push (registration endpoint) | Other domains **do not** duplicate user tables; they reference user IDs and ask Auth for authorization decisions |
| **Confession** | Posts, threads or categories as designed, moderation state, audit suitable for policy | Anonymity rules and moderator actions; no accidental identity leakage in APIs or logs |
| **Campus driver** | Ride requests, offers, trip lifecycle, driver/student linkage for trips, location updates as designed | Consistency of trip state; sensitive location minimized and retained only as needed |
| **Notifications** | Templates, delivery channels, per-user preferences, outbound job scheduling | Consumes **events** or calls from other domains; does not own confession or trip business rules |

### Internal APIs and events (cross-domain)

Concrete HTTP shapes belong in API docs; at architecture level, the following **contracts** should exist so modules stay loosely coupled inside the monolith:

1. **Auth → all domains:** Validate session or service context; expose role checks (e.g. moderator, driver) without exposing raw credential stores.
2. **Confession → Notifications:** **Post approved / rejected** (or equivalent) triggers user-visible notification according to preferences.
3. **Campus driver → Notifications:** **Trip state change** (assigned, arriving, completed, cancelled) triggers notifications to rider and driver as appropriate.
4. **Campus driver ↔ Auth:** **Driver eligibility** (verified driver role, optional document state) before showing or accepting trips.
5. **Async worker:** **Long-running or retryable work** (email/push fan-out, digest jobs, heavy moderation assists) runs in the separate worker process described below; API enqueues work or writes outbox rows — **idempotent** consumers.

Refine names and payloads when implementing; the important part is **one direction of dependency** (e.g. confession publishes “moderation outcome,” notifications subscribes).

### Process shape

- **One HTTP API** service hosting all domains with **module-level** enforcement of imports and schemas.
- **One async worker** (same codebase, different entrypoint) for queues, scheduled jobs, and notification delivery retries.

---

## Data and infrastructure

- **Primary database:** Relational store for core data; prefer **clear table ownership** per domain to avoid a shared grab-bag schema without an owner.
- **Optional Redis:** Caching, rate limits, ephemeral coordination; document which domain owns which keyspaces.
- **Object storage:** Media uploads (e.g. confession attachments); **private** buckets, presigned URLs or server-mediated upload as implemented.
- **Observability:** Accept `X-Request-Id` or generate one; propagate to worker and logs.

---

## Security (summary)

- **Trust boundary** is **mobile app ↔ API**; use TLS for all production traffic.
- **Anonymous confession:** Avoid logging raw content with account identifiers; define what metadata is stored and who can see it.
- **Campus driver:** Location data **minimization** and retention limits; align with platform permission UX in the Flutter driver feature.

---

## Evolution path

Extract **microservices** only when scaling or **team ownership** pressure is proven. Until then, keep **stable HTTP surface areas** per domain so a future split is mostly deployment wiring, not a rewrite of business logic.
