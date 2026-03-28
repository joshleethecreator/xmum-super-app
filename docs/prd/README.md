# Product requirements (PRD index)

Canonical entry point for product requirements. Each PRD is one initiative; filenames are stable IDs. Reading order and sections live inside each file (see headings), not in the filesystem alone.

## Table of contents

| Initiative | Summary | Document |
|------------|---------|----------|
| Confession MVP | Post, feed, report; aligns with near-term roadmap | [confession-mvp.md](confession-mvp.md) |

## How to add a PRD

1. Copy [_template.md](_template.md) to a new file: `docs/prd/<initiative-slug>.md`.
2. Fill sections from the top down: executive summary first (business readers), technical appendix last (engineering).
3. Add a row to the table above linking to the new file.

## Related documentation

- [Architecture overview](../ARCHITECTURE.md)
- [Moderation guide](../confession/MODERATION.md) (confession module)
- [Architecture decision records](../ADR/)
