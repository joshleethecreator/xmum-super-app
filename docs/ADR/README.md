# Architecture decision records (ADRs)

## Policy

When an ADR is required, and what belongs in one, is defined in [Governance.md](../../Governance.md) (Decision Making table and related notes).

## Layout

- Records live in this directory as Markdown: `NNNN-short-title.md`.
- The repo root file [`.adr-dir`](../../.adr-dir) points `adr-tools` at `docs/ADR` so commands work from any subdirectory.

## Optional: adr-tools CLI

ADRs may be authored by hand or with [adr-tools](https://github.com/npryce/adr-tools) (shell helpers for `new`, `list`, links).

### Installation

- **Debian / Ubuntu:** `sudo apt install adr-tools`
- **Other systems:** see the upstream README (clone and add `src` to `PATH`, or your OS package manager if available).

### Common commands

Run from anywhere inside the clone (the tool walks up to find `.adr-dir`):

```bash
adr list
adr new "Short title of the decision"
```

`adr new` opens `VISUAL` or `EDITOR` on the new file. For a non-interactive run (template only):

```bash
EDITOR=true adr new "Short title of the decision"
```

### Custom template

To match project wording or sections, add:

`docs/ADR/templates/template.md`

If that file exists, `adr new` uses it instead of the system default.

## Related

- [Decision log](../DECISION_LOG.md) — index of decisions (update when adding a substantive ADR).
