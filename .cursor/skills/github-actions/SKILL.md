---
name: github-actions
description: Create and maintain GitHub Actions workflows for CI/CD, checks, and automation. Use when the user asks to add CI, automate checks, set up deployment pipelines, or when a new workflow would clearly benefit a change being made. Always ask before creating.
---

# GitHub Actions

## Goal
Keep CI/CD modular: one workflow per concern, easy to enable/disable independently.

## Principles
- **One job, one file.** Each workflow does one thing (lint, test, deploy, remind). Never pack unrelated jobs into a single workflow.
- **Ask first.** Before creating or modifying a workflow, confirm with the user what trigger, scope, and permissions are appropriate.
- **Minimal permissions.** Use the narrowest `permissions:` block that works. Default to read-only; escalate only with justification.
- **Pin actions by major version** (e.g. `actions/checkout@v4`). Never use `@main` or `@master`.
- **Reuse over duplication.** Extract repeated steps into composite actions under `.github/actions/<name>/action.yml` when two or more workflows share logic.

## Workflow structure

```yaml
name: <human-readable name>

on:
  <trigger>:
    <filters>

permissions:
  contents: read          # only what's needed

jobs:
  <job-name>:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      # ... minimal steps
```

Place workflows in `.github/workflows/<slug>.yml`. Use lowercase kebab-case filenames matching the workflow's purpose (e.g. `lint-dart.yml`, `test-backend.yml`, `deploy-staging.yml`).

## Decision flow

When the user asks for CI or when a change would benefit from a workflow:

1. **Identify the concern** — lint, test, build, deploy, notification, policy check, etc.
2. **Check existing workflows** — read `.github/workflows/` to avoid duplicating or conflicting with what's already there.
3. **Propose before writing** — briefly describe the workflow (trigger, what it does, permissions) and ask the user to confirm.
4. **Write the workflow** — keep it short, commented only where non-obvious.
5. **Verify syntax** — run `actionlint` if available, otherwise review YAML structure manually.

## Naming conventions

| Concern | Filename | Example trigger |
|---------|----------|-----------------|
| Dart/Flutter lint | `lint-dart.yml` | `push`, `pull_request` |
| Dart/Flutter test | `test-dart.yml` | `push`, `pull_request` |
| Backend lint | `lint-backend.yml` | `push`, `pull_request` (path filter) |
| Backend test | `test-backend.yml` | `push`, `pull_request` (path filter) |
| Deploy (env) | `deploy-<env>.yml` | `push` to branch, `workflow_dispatch` |
| Release | `release.yml` | tag push `v*` |
| Policy / reminder | `<slug>-reminder.yml` | `pull_request` with path filter |

## Guardrails
- Never hardcode secrets in YAML. Use `${{ secrets.NAME }}` or environment-level secrets.
- Never use `pull_request_target` with checkout of PR head unless the security implications are explained and accepted.
- Avoid `workflow_run` chains unless genuinely needed; prefer direct triggers.
- If a workflow modifies repository contents (commits, releases), require explicit user approval before writing it.

## Composite actions

When extracting shared steps:

```
.github/
├── actions/
│   └── setup-flutter/
│       └── action.yml      # composite action
└── workflows/
    ├── lint-dart.yml        # uses: ./.github/actions/setup-flutter
    └── test-dart.yml        # uses: ./.github/actions/setup-flutter
```

Only create composite actions when reuse is concrete (two or more callers), not speculative.
