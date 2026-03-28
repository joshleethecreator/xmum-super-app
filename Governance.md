# Governance

This project is community-driven with maintainer stewardship.

## Roles

- **Maintainers**: review PRs, manage releases, enforce policies.
- **Contributors**: propose and implement changes via PRs.
- **Community members**: open issues, discuss ideas, report bugs.

## Maintainer path

- **Authoritative list**: Default review ownership follows [CODEOWNERS](CODEOWNERS) (`@maintainers` when your Git host supports that team). Maintainers keep that mapping accurate.
- **Becoming a maintainer**: An existing maintainer may nominate someone who has contributed meaningfully over time, behaves consistently with [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md), and can take on review and release duties. Current maintainers approve by **majority**. There is no fixed contribution quota; trust and sustained engagement matter more than metrics.
- **Responsibilities**: Day-to-day expectations are in [Maintainer expectations](#maintainer-expectations) below.
- **Stepping down**: Voluntary; give other maintainers brief notice and help hand off access (repo settings, secrets, release keys) and any in-flight work.
- **Removal or inactivity**: Conduct concerns follow [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) and its enforcement path. If a maintainer is inactive for roughly **three months** with no prior arrangement, remaining maintainers may review status and update [CODEOWNERS](CODEOWNERS) after good-faith contact.

## Decision Making

Use this rubric so contributors know how heavy a decision is before opening large PRs.

| Class | Examples | Requirement |
| ----- | -------- | ----------- |
| **Routine** | Bug fixes, copy, small UI tweaks, tests, internal refactors with no API change | Maintainer approval in the PR |
| **Significant** | New API surface, new dependency, schema or data model change, cross-module behavior change | PR with a **short rationale** in the description; add an **ADR** if the change is cross-cutting or hard to reverse |
| **Major** | New service boundary, auth or identity model, primary storage choice, breaking public API or contract | **ADR required** in `docs/ADR/` before merge (or in the same PR as the ADR if small and agreed upfront) |

Also:

- **Breaking changes**: Document in [CHANGELOG.md](CHANGELOG.md) with migration notes; see [Contributing.md](Contributing.md) for changelog conventions.
- **Security-sensitive fixes**: Follow [SECURITY.md](SECURITY.md) for reporting and disclosure; release notes may be coordinated with that process without repeating full policy here.

## Maintainer Expectations

- Review changes fairly and promptly.
- Document rationale for major decisions.
- Prioritize safety, reliability, and contributor experience.
- See [Maintainer path](#maintainer-path) for how people join, leave, or rotate the role.

## Releases and versioning

- **Who cuts releases**: Maintainers (or a maintainer-delegated **release manager** for a given cycle).
- **Version scheme**: [Semantic Versioning](https://semver.org/) (`MAJOR.MINOR.PATCH`).
- **Git tags**: `vMAJOR.MINOR.PATCH` (for example `v1.2.0`).
- **Changelog**: Before or as part of a release, move items from `## [Unreleased]` in [CHANGELOG.md](CHANGELOG.md) into a new dated `## [vX.Y.Z] - YYYY-MM-DD` section. Format and categories follow [Contributing.md](Contributing.md) (Keep a Changelog style).
- **Cadence**: **On demand** when maintainers agree a release is warranted; no fixed calendar requirement in the early stage.
- **Pre-releases** (optional): Use `vX.Y.Z-rc.N` or similar when maintainers want wider testing before a stable tag.

## Conflict Resolution

If disagreements persist:

1. Continue discussion in issue/PR with concrete tradeoffs.
2. Escalate to maintainers for final decision.
3. Record final rationale in an ADR for future reference.

## Related documentation

Read these before larger contributions or when touching architecture or policy:

- [Contributing.md](Contributing.md) — workflow, commits, changelog
- [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) — community standards
- [SECURITY.md](SECURITY.md) — reporting vulnerabilities
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) — system shape and boundaries
- [docs/ADR/](docs/ADR/) — architecture decision records (workflow and optional CLI: [docs/ADR/README.md](docs/ADR/README.md))
- [docs/DECISION_LOG.md](docs/DECISION_LOG.md) — decision index
