import 'package:dio/dio.dart';

import 'package:core/src/dto/error_response_dto.dart';
import 'package:core/src/error/app_exception.dart';

/// Converts a [DioException] into the project's [AppException] hierarchy.
abstract final class ErrorMapper {
  static AppException fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const NetworkException();

      case DioExceptionType.badResponse:
        final response = error.response;
        if (response == null) return const UnexpectedException();

        if (response.statusCode == 401) {
          return const UnauthorizedException();
        }

        final dto = _tryParseErrorDto(response.data);
        if (dto != null) {
          return ServerException(code: dto.code, message: dto.message);
        }
        return UnexpectedException(
          'Server error ${response.statusCode}',
        );

      default:
        return const UnexpectedException();
    }
  }

  static ErrorResponseDto? _tryParseErrorDto(Object? data) {
    if (data is Map<String, dynamic>) {
      try {
        return ErrorResponseDto.fromJson(data);
      } catch (_) {
        return null;
      }
    }
    return null;
  }
}
