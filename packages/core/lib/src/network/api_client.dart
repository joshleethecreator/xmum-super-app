import 'package:dio/dio.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:core/src/network/api_interceptors.dart';

part 'api_client.g.dart';

/// Thin Dio wrapper used by all feature repositories.
///
/// Constructed once in the shell DI layer and overridden via
/// [apiClientProvider] in [ProviderScope].
class ApiClient {
  ApiClient({required this.baseUrl, Dio? dio}) : _dio = dio ?? Dio() {
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    );
  }

  final String baseUrl;
  final Dio _dio;

  /// Adds [AuthInterceptor] and [ErrorInterceptor] after the Ref is available.
  void attach(Ref ref) {
    _dio.interceptors.addAll([
      AuthInterceptor(ref),
      ErrorInterceptor(),
    ]);
  }

  Dio get dio => _dio;
}

/// Provider overridden in the shell with a configured [ApiClient].
@riverpod
ApiClient apiClient(Ref ref) => throw UnimplementedError(
      'apiClientProvider must be overridden in the root ProviderScope.',
    );
