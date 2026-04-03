import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:xmum_app/app.dart';
import 'package:xmum_app/di/providers.dart';
import 'package:xmum_app/flavors/flavor_config.dart';

/// Initializes platform bindings and shared services, then launches the app.
///
/// Call from each flavor entry point (`main.dart`, `main_development.dart`,
/// etc.) after setting the [FlavorConfig].
Future<void> bootstrap(FlavorConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ProviderScope(
      overrides: buildRootOverrides(config),
      child: const App(),
    ),
  );
}
