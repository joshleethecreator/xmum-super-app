# Backend

This directory will contain the XMUM Super App modular monolith backend and its async worker process.

Domain boundaries and API conventions are defined in [docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md) and [ADR 0001](../docs/ADR/0001-modular-monolith-first.md).

## Planned domains

| Domain | Responsibility |
|---|---|
| Auth / User | Identities, credentials, sessions, roles, device-token registration |
| Confession | Posts, categories, moderation state, policy audit trail |
| Campus Driver | Ride requests, assignment / trip lifecycle, trip status transitions |
| Notifications | Templates, channel preferences, delivery scheduling / retries |

## Structure (to be planned)

The internal folder structure will be planned in a dedicated session once the technology stack decision for the backend is recorded as an ADR.
