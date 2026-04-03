import 'package:xmum_app/flavors/flavor.dart';

/// Per-flavor runtime configuration injected at app startup.
class FlavorConfig {
  const FlavorConfig({
    required this.flavor,
    required this.apiBaseUrl,
  });

  final Flavor flavor;
  final String apiBaseUrl;

  static const FlavorConfig development = FlavorConfig(
    flavor: Flavor.development,
    apiBaseUrl: 'http://10.0.2.2:8080/v1',
  );

  static const FlavorConfig staging = FlavorConfig(
    flavor: Flavor.staging,
    apiBaseUrl: 'https://api.staging.xmum.app/v1',
  );

  static const FlavorConfig production = FlavorConfig(
    flavor: Flavor.production,
    apiBaseUrl: 'https://api.xmum.app/v1',
  );
}
