# ADR 0002: Flutter client modules and API boundaries

## Status

Accepted

## Context

The product is a Flutter super app with multiple features (auth, confession, campus driver, notifications). The backend is a modular monolith ([ADR 0001](0001-modular-monolith-first.md)). The team is small; structure must stay shippable while avoiding tangled imports and unclear ownership of HTTP and routing.

## Decision

1. **Client packaging:** Organize the app as a **thin shell** (`xmum_app`) plus **feature packages** (`feature_auth`, `feature_confession`, `feature_campus_driver`, `feature_notifications`), with shared **`core`** (networking, env, shared DTOs, session contracts) and **`design_system`** (tokens and shared widgets). Dependency rule: features may depend on `core` and `design_system`; **`core` must not depend on feature packages**; **feature packages must not depend on each other**.

2. **Navigation:** A **single router** owned by the shell registers all routes; features supply route definitions or builders consumed by the shell so deep links and push targets stay consistent.

3. **Dependency injection:** Shared services (`ApiClient`, auth/session) are composed in the shell and injected into features via the project’s chosen DI mechanism.

4. **Public HTTP API style:** Expose a **versioned REST JSON** API from the monolith (e.g. path prefix `/v1/` or agreed version header). Request and response bodies use **explicit DTOs**; errors use a **stable machine-readable shape** (code + message, optional details) documented alongside OpenAPI or equivalent when available.

5. **Client observability:** Send a **correlation ID** header (e.g. `X-Request-Id`) on API calls so logs can be tied to user-reported issues.

## Consequences

- Feature work can proceed in parallel with fewer merge conflicts once packages exist; early single-app layout should still follow the same dependency direction in `lib/` until packages are extracted.
- Adding a new feature implies adding a package (or module) and shell route registration, not scattering network code in widgets.
- API versioning is explicit; breaking changes require a new version or documented migration.
- Correlation IDs slightly increase client responsibility but greatly simplify debugging across API and worker.
