# ADR 0001: Start with Modular Monolith

## Status

Accepted

## Context

The project targets an initial campus-scale audience and a small contributor team.
Early complexity should remain low while preserving a future scaling path.

## Decision

Adopt a modular monolith backend first, with clear domain boundaries for:

- Auth/User
- Confession
- Campus Driver
- Notifications

## Consequences

- Lower operational overhead and cost in early stages.
- Faster end-to-end delivery with simpler CI/CD.
- Future service extraction remains possible if scaling needs justify it.
