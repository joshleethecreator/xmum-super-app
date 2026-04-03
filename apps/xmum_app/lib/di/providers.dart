import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:xmum_app/flavors/flavor_config.dart';

/// Returns the list of provider overrides to pass to [ProviderScope].
///
/// This is the single place where shared services (ApiClient, session, etc.)
/// are constructed and wired. Features receive these via Riverpod reads on
/// their own providers, which delegate to the contracts defined in `core`.
List<Override> buildRootOverrides(FlavorConfig config) {
  return [
    apiClientProvider.overrideWithValue(
      ApiClient(baseUrl: config.apiBaseUrl),
    ),
  ];
}
