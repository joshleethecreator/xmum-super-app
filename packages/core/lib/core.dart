/// Public API surface for the `core` package.
///
/// Feature packages and the shell import only this file; nothing under
/// `src/` is part of the public contract.
library core;

// Network
export 'src/network/api_client.dart';
export 'src/network/request_metadata.dart';

// Error
export 'src/error/app_exception.dart';
export 'src/error/error_mapper.dart';

// Session
export 'src/session/session_notifier.dart';
export 'src/session/session_state.dart';

// DTOs
export 'src/dto/error_response_dto.dart';
