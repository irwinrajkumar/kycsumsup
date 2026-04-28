// ignore_for_file: file_names, avoid_print

import 'package:get_storage/get_storage.dart';

class AppStorage {
  get({String? key}) {
    return GetStorage().read(key!);
  }

  static remove({String? key}) {
    GetStorage().remove(key!);
  }

  static storeLogged(bool logged) {
    return GetStorage().write("logged", logged);
  }

  static getLogged() {
    return GetStorage().read("logged") ?? false;
  }

  save({String? key, dynamic value}) {
    GetStorage().write(key!, value);
  }

  static storeToken(String value) {
    return GetStorage().write("token", value);
  }

  static getToken() {
    return GetStorage().read("token");
  }

  static storeUserEmail(String value) {
    return GetStorage().write("email", value);
  }

  static getUserEmail() {
    return GetStorage().read("email");
  }

  static storeUserId(String value) {
    return GetStorage().write("id", value);
  }

  static getUserId() {
    return GetStorage().read("id");
  }

  static storeTwofa(String value) {
    return GetStorage().write("twofa", value);
  }

  static getTwofa() {
    return GetStorage().read("twofa");
  }

  static storeUserName(String value) {
    return GetStorage().write("user_name", value);
  }

  static getUserName() {
    return GetStorage().read("user_name");
  }

  static storeProfileImage(String value) {
    print("Profile image url : $value");
    return GetStorage().write("profileimg", value);
  }

  static getProfileImage() {
    return GetStorage().read("profileimg");
  }

  static storeRecovery(String value) {
    return GetStorage().write("recovery_code_status", value);
  }

  static getRecovery() {
    return GetStorage().read("recovery_code_status");
  }

  static storeFinger(int value) {
    return GetStorage().write("app_finger_status", value);
  }

  static getFinger() {
    return GetStorage().read("app_finger_status");
  }

  static storeFace(int value) {
    return GetStorage().write("app_face_status", value);
  }

  static getKycVerify() {
    return GetStorage().read("kyc_verify");
  }

  static storeKycVerify(int value) {
    return GetStorage().write("kyc_verify", value);
  }

  static getFace() {
    return GetStorage().read("app_face_status");
  }

  static clearAll() {
    return GetStorage().erase();
  }
}
