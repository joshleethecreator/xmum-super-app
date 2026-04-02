# Confession MVP

| Field | Value |
|-------|-------|
| Owner | TBD |
| Status | Draft |
| Last updated | 2026-03-28 |

## Executive summary

- **Problem:** Students need a safe, anonymous channel to share campus-related thoughts; the product must ship a minimal loop before broader super-app features.
- **Proposal:** Ship confession **post**, **feed**, and **report**, with moderation aligned to a documented workflow and minimum safety controls.
- **Expected impact:** Validates engagement and moderation operations at campus scale; unblocks trust and policy work for later modules.
- **Timeline (high level):** Near-term priority per project roadmap; campus driver and notifications follow after core auth and confession stability.

## Background / context

The XMUM Super App scopes an anonymous confession module with moderation as a first-class concern. This PRD defines the first shippable slice (MVP). Broader super-app architecture is modular (Flutter features, modular monolith backend); see the technical appendix.

## Goals and non-goals

### Goals

- Users can create anonymous confessions and browse a feed of published content.
- Users can report content that violates community standards.
- Moderators can review reports and take actions consistent with published policy.
- Basic abuse resistance (rate limits, simple filters, auditability) is in place for MVP.

### Non-goals

- Full campus driver or real-time trip flows (separate initiatives).
- Exhaustive ML-based moderation or legal/compliance sign-off text (reference ops and governance processes separately).

## Users and key scenarios

- **Student (poster):** Submits a confession; sees it appear according to publish/queue rules.
- **Student (reader):** Scrolls the feed of allowed posts.
- **Student (reporter):** Reports a post that feels harmful or spammy.
- **Moderator:** Works through a queue of reports, hides or keeps posts, and actions are auditable.

## Requirements

### Functional

- Post confession content through the app with anonymity preserved per product policy.
- Display a feed of confessions that are allowed under moderation rules.
- Report a post; report is visible to moderation workflow.
- Moderator tooling supports review and actions described in the moderation guide (keep, hide/remove, restrictions as applicable).

### Non-functional

- Rate limiting on post and report paths.
- Simple keyword/spam filters as a baseline (tunable).
- Audit log for moderator decisions.
- Alignment with moderation goals: safety, reduced abuse/harassment/spam (see linked guide).

## Success metrics and acceptance

- End-to-end path works: post → visible in feed (or queue) → report → moderator action → feed state reflects policy.
- Moderation workflow and minimum safety controls from the moderation guide are implementable without contradicting this PRD.
- Stakeholders can demo MVP without exposing non-moderated public harm vectors beyond documented residual risk.

## Scope and milestones

### MVP

- Post, feed, report, moderation queue and admin actions at the level described in [Moderation guide](../confession/MODERATION.md).

### Later phases

- Richer discovery, notifications, stronger automation, and cross-module identity/profile integration per [Roadmap](../../ROADMAP.md).

## Risks, open questions, and pending decisions

- Residual abuse risk with keyword-only filters; may need iterative policy and filter updates.
- Anonymous posting vs. accountability trade-offs (device/account restrictions) require product and governance alignment.
- Owner and approval workflow TBD (table above).

## Technical appendix

- **Architecture:** [../ARCHITECTURE.md](../ARCHITECTURE.md) — Flutter modular features (including confession), modular monolith API and worker pattern, data/infra overview.
- **Moderation (operational detail):** [../confession/MODERATION.md](../confession/MODERATION.md) — workflow, moderator actions, minimum safety controls.
- **ADR:** [0001-modular-monolith-first.md](../ADR/0001-modular-monolith-first.md) — backend modular monolith and domain boundaries (Auth/User, Confession, Campus Driver, Notifications).

### Architecture notes

- Confession lives as a bounded capability within the modular monolith; extraction to a separate service is explicitly deferred until scaling or ownership pressure justifies it (per ADR 0001).

## Glossary

| Term | Definition |
|------|------------|
| MVP | Minimum set of confession features shipped first: post, feed, report, with moderation. |
| Modular monolith | Single deployable backend with strict internal module boundaries. |
