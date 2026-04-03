# XMUM Super App

A source-available campus super app built with Flutter.

## Scope

- Confession module (anonymous posting with moderation)
- Campus driver module (ride request and trip tracking)
- Student-focused feature expansion over time

## Project Status

Early-stage community project. See `ROADMAP.md` for priorities.

## Repository layout

This repository is a [Melos](https://pub.dev/packages/melos) workspace. Top-level areas:

- `apps/xmum_app` — Flutter shell application (the runnable app)
- `packages/` — shared and feature packages (`core`, `design_system`, `feature_*`)
- `backend/` — modular monolith backend (planned; see [backend/README.md](backend/README.md))
- `docs/` — architecture, ADRs, module documentation

The concrete package graph matches [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Local development

Install [Flutter](https://docs.flutter.dev/get-started/install) and [Melos](https://pub.dev/packages/melos) (`dart pub global activate melos`; ensure the pub cache `bin` directory is on your `PATH`).

From the repository root:

```bash
melos bootstrap
melos run analyze
melos run test
```

Scripts are defined in [melos.yaml](melos.yaml). To run the app on a device or emulator:

```bash
cd apps/xmum_app
flutter run
```

For development or staging flavors and **Android emulator / device setup** (including when CLI `emulator` cannot find the SDK), see [apps/xmum_app/README.md](apps/xmum_app/README.md#android-emulator-and-devices).

## Documentation

- `Contributing.md` (contributor checklist, [commit messages](Contributing.md#commit-message-convention), PR rules)
- `Governance.md`
- `SECURITY.md`
- `SUPPORT.md`
- `docs/ARCHITECTURE.md`
- `docs/DECISION_LOG.md` — index of substantive ADRs (update when adding an ADR)
- `docs/modules/README.md` (module documentation index — PRDs, design docs, operational guides per module)
- `docs/ADR/` — ADR files; see `docs/ADR/README.md` for optional `adr-tools` usage and install notes

## License

Source-available, non-commercial terms. See `LICENSE`.
