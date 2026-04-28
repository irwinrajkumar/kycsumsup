// ignore_for_file: deprecated_member_use

import 'package:dio/dio.dart';
import 'package:kycsumsup/Utils/LocalUsage/app_service.dart';
import 'package:kycsumsup/Utils/LocalUsage/handle_error.dart';

class LoginAPI {
  AppServices services = AppServices();

  //Login API Function
  ///This function is used to login a user in Map format method
  Future<Response> doLogin(Map data) async {
    try {
      Response response =
          await services.request('login', body: data, method: "post");
      return response;
    } on DioError catch (e) {
      throw handleError(e);
    }
  }

///emailverification login otp 2 fa
  Future<Response> verifyEmailOTP(FormData data) async {
    try {
      Response response =
      await services.request('verify_otp', body: data, method: "post");
      return response;
    } on DioError catch (e) {
      throw handleError(e);
    }
  }

///Resend Api For 2 fa
  Future<Response> doReSendMail() async {
    try {
      Response response =
      await services.request('resendemail2fa', method: "post");
      return response;
    } on DioError catch (e) {
      throw handleError(e);
    }
  }

  ///google verification login otp
  Future<Response> verifyGoogleOTP(FormData data) async {
    try {
      Response response =
      await services.request('verifygoogle2fa', body: data, method: "post");
      return response;
    } on DioError catch (e) {
      throw handleError(e);
    }
  }

  // email Verify API Function For Account
  Future<Response> doEmailVerify(Map data) async {
    try {
      Response response =
      await services.request('verify_email', body: data, method: "post");
      return response;
    } on DioError catch (e) {
      throw handleError(e);
    }
  }


  // Resend email API Function For Account
  Future<Response> doResendmail(Map data) async {
    try {
      Response response =
      await services.request('resend_verify_email', body: data, method: "post");
      return response;
    } on DioError catch (e) {
      throw handleError(e);
    }
  }
}
