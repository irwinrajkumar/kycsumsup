// ignore_for_file: file_names, deprecated_member_use

import 'package:dio/dio.dart';
import 'package:kycsumsup/Utils/LocalUsage/app_service.dart';
import 'package:kycsumsup/Utils/LocalUsage/handle_error.dart';



class KycAPI {
  AppServices services = AppServices();

  Future<Response> getKycAccessToken() async {
    try {
      Response response =
          await services.request('getaccesstoken', method: "post");
      return response;
    } on DioError catch (e) {
      throw handleError(e);
    }
  }

  Future<Response> getKycDetails() async {
    try {
      Response response =
          await services.request('sumsubkycdetail', method: "post");
      return response;
    } on DioError catch (e) {
      throw handleError(e);
    }
  }
}
