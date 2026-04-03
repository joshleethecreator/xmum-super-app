# Contributing Guide

Thanks for contributing to XMUM Super App.

## Contents

1. [Quick Start](#quick-start)
2. [New features and documentation](#new-features-and-documentation)
3. [Architecture decisions (ADRs)](#architecture-decisions-adrs)
4. [Branch Naming](#branch-naming)
5. [Pull Request Rules](#pull-request-rules)
6. [Code Standards](#code-standards)
7. [Commit Message Convention](#commit-message-convention)
8. [Changelog](#changelog)
9. [Required Checks Before Merge](#required-checks-before-merge)

## Quick Start

1. Fork and clone the repository.
2. Install [Flutter](https://docs.flutter.dev/get-started/install) and [Melos](https://pub.dev/packages/melos). Activate Melos with `dart pub global activate melos` and ensure the pub cache `bin` directory is on your `PATH` so `melos` is available.
3. From the repository root, run `melos bootstrap` to link local packages in the workspace.
4. Before opening a PR, run `melos run analyze` and `melos run test` (see [melos.yaml](melos.yaml) for other scripts such as `format` and `build_runner`).
5. Create a feature branch from `main`.
6. Keep changes small and scoped to one concern.

To run the Flutter shell locally, use `cd apps/xmum_app` and `flutter run`; flavor entrypoints are described in [apps/xmum_app/README.md](apps/xmum_app/README.md).

## New features and documentation

Use this when adding a **new product area** or **major initiative** (new module, MVP slice, or cross-team scope). Small UI tweaks and routine bugfixes usually only need a good PR and, if notable, a [Changelog](#changelog) line.

| Step | What to do |
|------|------------|
| **Module folder** | Copy [docs/modules/_template/](docs/modules/_template/) to `docs/modules/<module-slug>/`. Fill in `prd.md` first, then technical docs as needed. Delete skeleton files that don't apply and add a row to [docs/modules/README.md](docs/modules/README.md). |
| **Module docs** | PRD, design docs, and operational guides live together inside each module folder (e.g. [docs/modules/confession/](docs/modules/confession/)). Keep system-wide shape in [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md); do not duplicate global architecture in every module folder. |
| **ADRs** | When a choice is hard to reverse or sets a precedent for the whole repo, follow [Governance.md](Governance.md) and [docs/ADR/README.md](docs/ADR/README.md). |
| **Changelog** | User-visible or otherwise notable changes go under `## [Unreleased]` in [CHANGELOG.md](CHANGELOG.md). |

## Architecture decisions (ADRs)

See [Governance.md](Governance.md) for when an ADR is required. File naming, optional [adr-tools](https://github.com/npryce/adr-tools) install, and commands are in [docs/ADR/README.md](docs/ADR/README.md).

## Branch Naming

- `feature/<short-name>` for new features
- `fix/<short-name>` for bug fixes
- `docs/<short-name>` for documentation changes
- `chore/<short-name>` for tooling and maintenance work

## Pull Request Rules

- Keep PRs focused and small.
- Include a clear problem statement and approach.
- Add test notes for what you validated.
- Link related issues where relevant.
- Mention breaking changes explicitly.

## Code Standards

- Prefer simple and readable code.
- Keep module boundaries clear.
- Avoid breaking public contracts without documenting migration steps.
- Add comments only when logic is non-obvious.

## Commit Message Convention

Use [Conventional Commits](https://www.conventionalcommits.org/) in **English only**, with a **neutral technical** tone. Messages have a subject line; include a **short body on almost every commit**; add **footers** when they apply (issues, breaking changes, co-authors).

### Subject line

- **Pattern:** `type(optional-scope): description`
- **Description:** Imperative mood, lowercase after the colon, no trailing period. Aim for ~50 characters; keep the full subject ≤72 characters.
- **Scope:** Use when it helps navigation (e.g. `confession`, `driver`, `auth`, `docs`); omit if it would be vague or redundant.
- **One logical change per commit** when possible; if you combine concerns, say so briefly in the body.

### Body

- Default to **1–3 short lines** after a blank line, wrapped at ~72 characters.
- Prefer **what** changed beyond the subject; add **why** when it is not obvious. Mention edge cases or follow-ups in one line if needed.
- Do not repeat the subject or write a long essay unless the change requires it.

### Footers

Use when relevant:

- **Issues / PRs:** `Closes #123`, `Fixes #456`, or `Refs #789`
- **Breaking changes:** `BREAKING CHANGE: <what changed and migration>` (or `!` after `type`/`scope` if you use that consistently across the repo)
- **Collaboration:** `Co-authored-by: Name <email>`

### Allowed types

- `feat` — new feature
- `fix` — bug fix
- `docs` — documentation only
- `style` — formatting, whitespace, etc. (no behavior change)
- `refactor` — internal improvement without behavior change
- `test` — add or update tests
- `chore` — maintenance (tooling, dependencies, scripts)
- `perf` — performance improvement
- `ci` — CI/CD changes
- `build` — build system or packaging changes

### Template

```text
type(scope): short imperative description

Short body: what this does beyond the subject. Why, if not obvious.
Optional second line for edge cases or follow-ups.

Closes #123
```

### Examples

```text
feat(auth): add OAuth callback handler

Wire the redirect URI and exchange code for tokens. Session is
created only after id_token validation succeeds.

Closes #42
```

```text
fix(api): return 404 for missing course enrollments

Previously returned 500 when the join row was absent; align with
other resource endpoints.
```

```text
feat(confession): add report reason selection

Extend the report sheet with predefined reasons and persist choice
on submit.
```

### What to avoid

- Vague subjects (`fixed stuff`, `feat: updates`) or missing type.
- Subject lines over ~72 characters or ending with `.`
- Bodies that only restate the subject
- Mixing unrelated changes in one commit without calling it out in the body
- Large “misc” commits that are hard to review

## Changelog

Update `CHANGELOG.md` when your change is **user-visible or otherwise notable** (features, fixes, security, breaking changes, significant docs). Put new notes under **`## [Unreleased]`** in the same PR when practical.

This project follows the [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) principles: one human-readable file, with changes grouped by **type**. Use these headings (omit a section if it is empty for that release):

| Heading | Use for |
|---------|---------|
| **Added** | New features |
| **Changed** | Changes in existing behavior |
| **Deprecated** | Features marked for future removal |
| **Removed** | Removed features or APIs |
| **Fixed** | Bug fixes |
| **Security** | Vulnerability fixes or hardening |

Write entries as short, imperative bullets (like commit summaries). Breaking changes should say what broke and what to do instead; they often belong under **Changed** or **Removed** with explicit wording.

## Required Checks Before Merge

- `melos run analyze` passes (or equivalent `dart analyze` per package if agreed in the PR)
- `melos run test` passes where tests apply
- Documentation updated when behavior changes
- `CHANGELOG.md` updated when the change is notable (see [Changelog](#changelog))
- PR description includes test notes and impact

[↑ Back to Contents](#contents)
