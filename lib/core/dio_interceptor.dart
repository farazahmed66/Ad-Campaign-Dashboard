import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

final dioLoggingInterceptor = PrettyDioLogger(
    requestHeader: true,
    requestBody: true,
    responseBody: true,
    responseHeader: false,
    error: true,
    compact: true);

final _log = Logger();

var dioInterceptor = InterceptorsWrapper(
  onRequest: (options, handler) async {
    handler.next(options);
  },
  onResponse: (response, handler) {
    if (response.data is String) {
      try {
        response.data = jsonDecode(response.data as String);
      } catch (e) {
        _log.w('Response body could not be decoded as JSON', error: e);
      }
    }
    handler.next(response);
  },
  onError: (DioException err, handler) async {
    handler.next(err);
  },
);
