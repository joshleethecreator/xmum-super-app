# ADR 0003: Module-centric documentation layout

## Status

Accepted

## Context

Documentation was split across several top-level folders (`docs/prd/`, `docs/campus-driver-app/`, `docs/confession/`) with no consistent per-module structure. PRDs lived separately from their module's technical docs, causing broken cross-links and no clear template for adding new modules. A redundant `technical-design.md` duplicated content already present in the split api/backend/frontend/infra files.

## Decision

Adopt a module-centric layout under `docs/modules/`:

- Each super-app module gets one folder containing its PRD, design docs, and operational guides.
- A `_template/` skeleton defines the standard file set for new modules.
- Cross-cutting docs (`ARCHITECTURE.md`, `ADR/`, `DECISION_LOG.md`) stay at the `docs/` root.
- Redundant summary documents (e.g. `technical-design.md`) are removed in favor of the authoritative split files.

## Consequences

- All docs for a module are co-located; cross-references are same-folder relative links.
- Adding a new module is a copy of `_template/` plus filling in content.
- The old `docs/prd/` index and per-module top-level folders are removed.
- Existing ADR and architecture docs are unaffected.
