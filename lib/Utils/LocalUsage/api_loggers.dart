

// ignore_for_file: file_names, deprecated_member_use

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class ApiLogger extends Interceptor{

  final int maxCharacters = 5000;
  var logger = Logger(
    printer: PrettyPrinter(),
  );

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // TODO: implement onResponse
    String responseAsString = response.data.toString();
    if (responseAsString.length > maxCharacters) {
      int iterations =
      (responseAsString.length / maxCharacters).floor();
      for (int i = 0; i <= iterations; i++) {
        int endingIndex = i * maxCharacters + maxCharacters;
        if (endingIndex > responseAsString.length) {
          endingIndex = responseAsString.length;
        }
        logger.i(responseAsString.substring(i * maxCharacters, endingIndex));
      }
    } else {
      logger.i(response.data.toString());
    }
    super.onResponse(response, handler);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // TODO: implement onRequest
    logger.w('${options.baseUrl} ${options.path}');
    logger.w('${options.headers}');
    logger.w(options.method);
    logger.wtf(options.data);
    super.onRequest(options, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    // TODO: implement onError
    logger.e(err.error);
    logger.e(err.message);
    super.onError(err, handler);
  }

  // @override
  // void onError(DioExceptions err, ErrorInterceptorHandler handler) {
  //   // TODO: implement onError
  //   logger.e(err.error);
  //   logger.e(err.message);
  //   super.onError(err, handler);
  // }
}