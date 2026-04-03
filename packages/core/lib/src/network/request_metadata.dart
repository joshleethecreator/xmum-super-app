import 'dart:math';

/// Generates and propagates a correlation ID for each outbound API request.
///
/// The generated ID is sent as `X-Request-Id` so server logs and client
/// bug reports can be correlated end-to-end.
abstract final class RequestMetadata {
  static const String _headerKey = 'X-Request-Id';

  /// Returns a new random hex correlation ID.
  static String newCorrelationId() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Header name used on every outbound request.
  static String get headerKey => _headerKey;
}
