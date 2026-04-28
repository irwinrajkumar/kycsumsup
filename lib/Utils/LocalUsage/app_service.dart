// ignore_for_file: deprecated_member_use, avoid_print
import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'app_storage.dart';

final options = CacheOptions(
  store: MemCacheStore(),
  policy: CachePolicy.request,
  hitCacheOnErrorExcept: [ 403],
  maxStale: const Duration(minutes: 5),
  priority: CachePriority.normal,
  cipher: null,
  keyBuilder: CacheOptions.defaultCacheKeyBuilder,
  allowPostMethod: true,
);
class AppServices {
  static String p2pWebSocketUrl = "wss://new.demozab.com:8459";
  final Dio dio = Dio(BaseOptions(
    baseUrl: "https://new.demozab.com/vristopay/vristopay-api/public/api/",
    // baseUrl: "https://mapi.bitmet.net/api/",
    validateStatus: (status) {
      return status! < 500;
    },
    headers: {
      "Connection": "keep-alive",
    },
    connectTimeout: const Duration(minutes: 1),
    receiveTimeout: const Duration(minutes: 1),
  ))
    ..interceptors.add(DioCacheInterceptor(options: options))
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
    ));


  Future<Response> request(String url, {dynamic body, String? method}) async {


    // // Check if there is an active internet connection
    // if (connectivityResult == ConnectivityResult.none) {
    // //  _showNoInternetDialog(context);
    // print("No internet");
    // }

    var token = AppStorage.getToken().toString();
    print("Auth token$token");
    var response = dio.request(url,
        data: body ?? '',
        options: Options(
            method: method,
            headers: {'Authorization': 'Bearer $token'}
        ));
    return response;
  }

}

class DioExceptions implements Exception {
  DioExceptions.fromDioError(DioError dioError) {
    switch (dioError.type) {
      case DioErrorType.cancel:
        message = "Request to API server was cancelled";
        break;
      case DioErrorType.connectionTimeout:
        message = "Connection timeout with API server";
        break;
      case DioErrorType.connectionError:
        message = "Connection to API server failed due to internet connection";
        break;
      case DioErrorType.receiveTimeout:
        message = "Receive timeout in connection with API server";
        break;
      case DioErrorType.unknown:
        message = handleError(
            dioError.response!.statusCode!, dioError.response!.data);
        break;
      case DioErrorType.sendTimeout:
        message = "Send timeout in connection with API server";
        break;
      default:
        message = "Something went wrong";
        break;
    }
  }
// class DioExceptions implements Exception {
//   DioExceptions.fromDioExceptions(DioExceptions DioExceptions) {
//     switch (DioExceptions.type) {
//       case DioExceptionsType.cancel:
//         message = "Request to API server was cancelled";
//         break;
//       case DioExceptionsType.connectionTimeout:
//         message = "Connection timeout with API server";
//         break;
//       case DioExceptionsType.connectionError:
//         message = "Connection to API server failed due to internet connection";
//         break;
//       case DioExceptionsType.receiveTimeout:
//         message = "Receive timeout in connection with API server";
//         break;
//       case DioExceptionsType.unknown:
//         message = handleError(
//             DioExceptions.response!.statusCode!, DioExceptions.response!.data);
//         break;
//       case DioExceptionsType.sendTimeout:
//         message = "Send timeout in connection with API server";
//         break;
//       default:
//         message = "Something went wrong";
//         break;
//     }
//   }

  String message = '';

  String handleError(int statusCode, dynamic error) {
    switch (statusCode) {
      case 400:
        return 'Bad request';
      case 401:
        return 'Unauthenticated';
      case 404:
        return error["message"];
      case 500:
        return 'Internal server error';
      default:
        return 'Oops!, Something went wrong';
    }
  }

  @override
  String toString() => message;
}

