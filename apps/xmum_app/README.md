# xmum_app (shell)

Flutter shell for XMUM Super App: bootstrap, routing, dependency injection, and flavor configuration.

## Run

From this directory (or pass `--project-dir`):

```bash
flutter run
```

Default entrypoint is `lib/main.dart` (production flavor).

## Android emulator and devices

Follow the platform install you use ([Flutter: set up Android](https://docs.flutter.dev/platform-integration/android/setup), [Android Emulator](https://developer.android.com/studio/run/emulator) overview). SDK paths and UI differ by OS; your **Android SDK location** is whatever Android Studio reports under **Settings → Languages & Frameworks → Android SDK** (or the SDK Manager), not something this repo fixes.

**Typical workflow (any machine):**

1. Install Android Studio (or the command-line tools), accept SDK licenses, create an AVD in **Device Manager**.
2. Run `flutter doctor` and resolve Android toolchain warnings.
3. Start the emulator from **Device Manager** (or your IDE’s device picker), or connect a physical device with USB debugging.
4. From this app directory, run `flutter run` (or pick the device in your IDE). `flutter devices` lists what Flutter sees.

**CLI `emulator` (optional):** If you start the emulator from a terminal, use the `emulator` binary inside **your** SDK’s `emulator/` folder, and point tools at that SDK with `ANDROID_HOME` and `ANDROID_SDK_ROOT` (both should be the SDK root directory). AVD names come from Device Manager or `emulator -list-avds` when those variables are set.

**Troubleshooting:** For generic Android setup issues, see [Flutter: Install troubleshooting (Android)](https://docs.flutter.dev/install/troubleshoot#android-setup). **Linux CLI quirk:** A distro `emulator` on `PATH` may not match your real SDK; `emulator -avd …` can fail with **Cannot find AVD system path** or missing **`ANDROID_SDK_ROOT`**. Fix by setting `ANDROID_HOME` and `ANDROID_SDK_ROOT` to your SDK root (check Android Studio’s SDK path), invoking `"$ANDROID_HOME/emulator/emulator"`, or launching the AVD from Device Manager instead of the terminal.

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
