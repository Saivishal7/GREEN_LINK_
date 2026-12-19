import 'dart:async';
import 'dart:io';

import 'package:serverpod_client/serverpod_client.dart';

/// Categorized application error types for consistent UI handling.
enum AppErrorType {
  network,
  server,
  unauthorized,
  validation,
  notFound,
  unimplemented,
  unknown,
}

/// Structured error model separating user-friendly messaging from diagnostics.
class AppError {
  final AppErrorType type;
  final String title;
  final String message;
  final String? technicalDetail;
  final bool isRetryable;

  const AppError({
    required this.type,
    required this.title,
    required this.message,
    this.technicalDetail,
    this.isRetryable = true,
  });

  factory AppError.network([String? detail]) => AppError(
        type: AppErrorType.network,
        title: 'Backend Unavailable',
        message:
            'Unable to reach the GreenLink Serverpod backend. Check your connection or switch to Demo Mode.',
        technicalDetail: detail,
        isRetryable: true,
      );

  factory AppError.unauthorized([String? detail]) => AppError(
        type: AppErrorType.unauthorized,
        title: 'Session Expired',
        message: 'Your authentication session has expired. Please sign in again.',
        technicalDetail: detail,
        isRetryable: false,
      );

  factory AppError.server([String? detail]) => AppError(
        type: AppErrorType.server,
        title: 'Server Error',
        message: 'The GreenLink server encountered an unexpected error.',
        technicalDetail: detail,
        isRetryable: true,
      );

  factory AppError.unimplemented(String featureName) => AppError(
        type: AppErrorType.unimplemented,
        title: 'Live Endpoint Not Connected',
        message:
            '$featureName is not yet connected to a live Serverpod endpoint. Switch to Demo Mode to explore this workflow.',
        isRetryable: false,
      );

  factory AppError.fromException(Object error) {
    if (error is AppError) return error;
    if (error is UnimplementedError) {
      return AppError.unimplemented(
        error.message ?? 'This Live Mode feature',
      );
    }
    if (error is SocketException || error is TimeoutException) {
      return AppError.network(error.toString());
    }
    if (error is ServerpodClientException) {
      final msg = error.message.toLowerCase();
      if (msg.contains('401') ||
          msg.contains('403') ||
          msg.contains('unauthorized') ||
          msg.contains('forbidden')) {
        return AppError.unauthorized(error.message);
      }
      if (msg.contains('404') || msg.contains('not found')) {
        return AppError(
          type: AppErrorType.notFound,
          title: 'Resource Not Found',
          message: 'The requested record could not be found on the server.',
          technicalDetail: error.message,
          isRetryable: false,
        );
      }
      if (msg.contains('500') || msg.contains('internal server')) {
        return AppError.server(error.message);
      }
      return AppError.network(error.message);
    }
    return AppError(
      type: AppErrorType.unknown,
      title: 'Unexpected Error',
      message: 'An unexpected error occurred while processing your request.',
      technicalDetail: error.toString(),
      isRetryable: true,
    );
  }
}
