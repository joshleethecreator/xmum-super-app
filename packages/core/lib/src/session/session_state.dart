import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_state.freezed.dart';

@freezed
sealed class SessionState with _$SessionState {
  const factory SessionState.unauthenticated() = Unauthenticated;

  const factory SessionState.authenticated({
    required String userId,
    required String token,
  }) = Authenticated;
}

extension SessionStateX on SessionState {
  bool get isAuthenticated => this is Authenticated;

  /// Returns the bearer token for authenticated sessions; null otherwise.
  String? get token => switch (this) {
        Authenticated(:final token) => token,
        _ => null,
      };
}
