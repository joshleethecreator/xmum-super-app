# xmum_app (shell)

Flutter shell for XMUM Super App: bootstrap, routing, dependency injection, and flavor configuration.

## Run

From this directory (or pass `--project-dir`):

```bash
flutter run
```

Default entrypoint is `lib/main.dart` (production flavor).

## Flavors

| Flavor | Entrypoint |
|--------|------------|
| Production | `lib/main.dart` |
| Development | `lib/main_development.dart` |
| Staging | `lib/main_staging.dart` |

Example:

```bash
flutter run -t lib/main_development.dart
```

Each entrypoint selects the matching `FlavorConfig` in `lib/flavors/flavor_config.dart`.
