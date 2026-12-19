/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../shared/models/error_code.dart' as _ioopd7vc;

abstract class GreenLinkException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  GreenLinkException._({
    required this.message,
    required this.code,
  });

  factory GreenLinkException({
    required String message,
    required _ioopd7vc.ErrorCode code,
  }) = _GreenLinkExceptionImpl;

  factory GreenLinkException.fromJson(Map<String, dynamic> jsonSerialization) {
    return GreenLinkException(
      message: jsonSerialization['message'] as String,
      code: _ioopd7vc.ErrorCode.fromJson((jsonSerialization['code'] as String)),
    );
  }

  String message;

  _ioopd7vc.ErrorCode code;

  /// Returns a shallow copy of this [GreenLinkException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GreenLinkException copyWith({
    String? message,
    _ioopd7vc.ErrorCode? code,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GreenLinkException',
      'message': message,
      'code': code.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GreenLinkException',
      'message': message,
      'code': code.toJson(),
    };
  }

  @override
  String toString() {
    return 'GreenLinkException(message: $message, code: $code)';
  }
}

class _GreenLinkExceptionImpl extends GreenLinkException {
  _GreenLinkExceptionImpl({
    required String message,
    required _ioopd7vc.ErrorCode code,
  }) : super._(
         message: message,
         code: code,
       );

  /// Returns a shallow copy of this [GreenLinkException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GreenLinkException copyWith({
    String? message,
    _ioopd7vc.ErrorCode? code,
  }) {
    return GreenLinkException(
      message: message ?? this.message,
      code: code ?? this.code,
    );
  }
}
