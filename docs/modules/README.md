# Module documentation

Each super-app module has its own folder containing product requirements, design docs, and operational guides. Cross-cutting architecture lives in [`../ARCHITECTURE.md`](../ARCHITECTURE.md).

## Modules

| Module | Summary | Folder |
|--------|---------|--------|
| Confession | Anonymous posting with moderation (MVP) | [`confession/`](confession/) |
| Campus Driver | Campus ride request and driver matching | [`campus-driver/`](campus-driver/) |

## Adding a new module

1. Copy [`_template/`](_template/) to a new folder: `docs/modules/<module-slug>/`.
2. Fill in `prd.md` first (product readers), then technical docs (engineering).
3. Delete any skeleton files that don't apply and update the module `README.md`.
4. Add a row to the table above.

## Related

- [Architecture overview](../ARCHITECTURE.md)
- [Architecture decision records](../ADR/)
