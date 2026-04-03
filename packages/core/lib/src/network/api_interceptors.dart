import 'package:dio/dio.dart';
import 'package:riverpod/riverpod.dart';

import 'package:core/src/session/session_notifier.dart';
import 'package:core/src/session/session_state.dart';
import 'package:core/src/network/request_metadata.dart';

/// Attaches a correlation ID and the current bearer token to every request.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._ref);

  final Ref _ref;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[RequestMetadata.headerKey] =
        RequestMetadata.newCorrelationId();

    final session = _ref.read(sessionStateProvider).valueOrNull;
    if (session != null && session.isAuthenticated) {
      options.headers['Authorization'] = 'Bearer ${session.token}';
    }

    handler.next(options);
  }
}

/// Maps non-2xx responses to [DioException] so [ErrorMapper] can handle them.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Propagate as-is; ErrorMapper converts DioException to AppException.
    handler.next(err);
  }
}
