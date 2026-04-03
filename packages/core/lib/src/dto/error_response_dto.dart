import 'package:json_annotation/json_annotation.dart';

part 'error_response_dto.g.dart';

/// Stable machine-readable error shape returned by the API.
///
/// Contract: `{ "code": "...", "message": "...", "details": { ... } }`
@JsonSerializable()
class ErrorResponseDto {
  const ErrorResponseDto({
    required this.code,
    required this.message,
    this.details,
  });

  final String code;
  final String message;
  final Map<String, dynamic>? details;

  factory ErrorResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorResponseDtoToJson(this);
}
