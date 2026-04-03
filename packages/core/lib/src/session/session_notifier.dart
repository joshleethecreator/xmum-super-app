import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:core/src/session/session_state.dart';

part 'session_notifier.g.dart';

const _kTokenKey = 'xmum_auth_token';
const _kUserIdKey = 'xmum_user_id';

/// Manages authentication session state with secure token persistence.
///
/// Exposed as [sessionStateProvider]; the shell overrides the secure storage
/// instance in tests. Features read session state through this provider.
@riverpod
class SessionNotifier extends _$SessionNotifier {
  late final FlutterSecureStorage _storage;

  @override
  Future<SessionState> build() async {
    _storage = const FlutterSecureStorage();
    return _restoreSession();
  }

  Future<SessionState> _restoreSession() async {
    final token = await _storage.read(key: _kTokenKey);
    final userId = await _storage.read(key: _kUserIdKey);
    if (token != null && userId != null) {
      return SessionState.authenticated(userId: userId, token: token);
    }
    return const SessionState.unauthenticated();
  }

  Future<void> authenticate({
    required String userId,
    required String token,
  }) async {
    await _storage.write(key: _kTokenKey, value: token);
    await _storage.write(key: _kUserIdKey, value: userId);
    state = AsyncData(SessionState.authenticated(userId: userId, token: token));
  }

  Future<void> signOut() async {
    await _storage.deleteAll();
    state = const AsyncData(SessionState.unauthenticated());
  }
}

/// Convenience alias so other packages can read session state concisely.
final sessionStateProvider = sessionNotifierProvider;
