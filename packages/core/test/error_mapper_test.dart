import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:test/test.dart';

void main() {
  group('ErrorMapper', () {
    test('maps connection timeout to NetworkException', () {
      final dio = DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.connectionTimeout,
      );
      expect(ErrorMapper.fromDio(dio), isA<NetworkException>());
    });

    test('maps 401 to UnauthorizedException', () {
      final dio = DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 401,
        ),
      );
      expect(ErrorMapper.fromDio(dio), isA<UnauthorizedException>());
    });

    test('maps well-formed error body to ServerException', () {
      final dio = DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 400,
          data: {'code': 'VALIDATION_ERROR', 'message': 'Invalid input'},
        ),
      );
      final result = ErrorMapper.fromDio(dio);
      expect(result, isA<ServerException>());
      expect((result as ServerException).code, 'VALIDATION_ERROR');
    });
  });
}
