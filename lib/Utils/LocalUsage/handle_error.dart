// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:dio/dio.dart';


handleError(DioError error) {
  //log(error.response.toString());
  if (error.message!.contains('SocketException')) {
    return 'Cannot connect to the internet. Please try again later.';
  }
  if (error.type == DioErrorType.receiveTimeout) {
    return 'Received timed out. Please retry again.';
  }
  if (error.type == DioErrorType.connectionTimeout) {
    return 'Connection timed out. Please retry again.';
  }
  if (error.type == DioErrorType.sendTimeout) {
    return 'Send timed out. Please retry again.';
  }
  if (error.response == null || error.response!.data is String) {
    return 'Response is null or blank.';
  }
  return 'Something went wrong. Please try again later.';
}




String handleDioExceptions(DioException error) {
  if (error.error is SocketException) {
    return 'Cannot connect to the internet. Please try again later.';
  }

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return 'Connection timed out. Please retry again.';

    case DioExceptionType.sendTimeout:
      return 'Send request timed out. Please retry again.';

    case DioExceptionType.receiveTimeout:
      return 'Receive response timed out. Please retry again.';

    case DioExceptionType.badResponse:
      return _handleBadResponse(error.response);

    case DioExceptionType.cancel:
      return 'Request was cancelled. Please try again.';

    case DioExceptionType.unknown:
      return 'Something went wrong. Please try again later.';

    default:
      return 'Unexpected error occurred. Please try again.';
  }
}

/// Handle `badResponse` cases like 400, 401, 403, 500, etc.
String _handleBadResponse(Response<dynamic>? response) {
  if (response == null) return 'No response received from server.';

  switch (response.statusCode) {
    case 400:
      return 'Bad request. Please check your input.';
    case 401:
      return 'Unauthorized. Please login again.';
    case 403:
      return 'Access denied. You do not have permission.';
    case 404:
      return 'Requested resource not found.';
    case 500:
      return 'Internal server error. Please try again later.';
    default:
      return 'Server error: ${response.statusCode}. Please try again.';
  }
}

