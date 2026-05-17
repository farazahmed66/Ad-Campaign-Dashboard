import 'package:dio/dio.dart';

class ErrorHandler {
  static String getMessage(DioException e) {
    if (e.response != null) {
      final data = e.response!.data;
      if (data is Map<String, dynamic>) {
        final msg = data['message'];
        if (msg is String && msg.isNotEmpty) return msg;
      }
      return 'Server error (${e.response!.statusCode})';
    }

    return switch (e.type) {
      DioExceptionType.connectionTimeout => 'Connection timed out. Check your network.',
      DioExceptionType.receiveTimeout    => 'Server took too long to respond.',
      DioExceptionType.sendTimeout       => 'Request timed out. Try again.',
      DioExceptionType.connectionError   => 'No internet connection.',
      DioExceptionType.cancel            => 'Request was cancelled.',
      _                                  => 'Something went wrong. Try again.',
    };
  }
}
