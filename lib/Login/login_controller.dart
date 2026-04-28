// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kycsumsup/Kyc_main_view.dart';
import 'package:kycsumsup/Utils/Custom%20Widgets/custom%20Toast%20Message.dart';
import 'package:kycsumsup/Utils/LocalUsage/LocalizationManager.dart';
import 'package:kycsumsup/Utils/LocalUsage/app_storage.dart';
import 'login_api.dart';

class LoginController with ChangeNotifier {
  LoginAPI loginAPIApi = LoginAPI();

  // TextEditingController emailTextController = TextEditingController(text: "u1@mailinator.com");
  // TextEditingController passwordTextController = TextEditingController(text: "Test@123");

  TextEditingController emailTextController = TextEditingController();
  TextEditingController passwordTextController = TextEditingController();

  /// Text Field For the Account OTP
  TextEditingController verifyOtpTextController = TextEditingController();

  ///verify TextController///
  TextEditingController emailVerificationOTPTextController =
      TextEditingController();
  TextEditingController googleVerificationOTPTextController =
      TextEditingController();
  String FCM='';
  String fcmToken='';
  String deviceType='android';
  /// for clear data
  clear() {
    emailTextController.clear();
    passwordTextController.clear();
    verifyOtpTextController.clear();
    emailVerificationOTPTextController.clear();
    googleVerificationOTPTextController.clear();
  }
  Map<String, String?> formErrors = {};
  final otpEmailFormKey = GlobalKey<FormState>();
  String otpErrorMessage='';
  final otpGoogleFormKey = GlobalKey<FormState>();
  String otpGoogleErrorMessage='';
String selectLauguage='English';
List<LanguageDeatils>lauguageList=[
  LanguageDeatils(
    name: 'English',
    image: 'assets/Onboarding Images/english.svg',
  ),
  LanguageDeatils(
    name: 'Turkish',
    image: 'assets/Onboarding Images/turkish.svg',
  )
];

  ///This focus node is used to focus the text field
  FocusNode emailNode = FocusNode();
  FocusNode passwordNode = FocusNode();

  ///This Bool is for change email and mobile
  bool isPressedIcons = true;

  ///This boolean is used to toggle the password visibility
  bool isPassword = false;

  ///This boolean is used to set the loader
  bool isLoading = false;

  ///This function is used to toggle the password visibility
  isPasswordFunc(bool isToggle) {
    isPassword = !isToggle;
    notifyListeners();
  }

  ///This function is used to set the loader
  setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }

  ///This function is used to validate
  var emailValidation = AutovalidateMode.onUserInteraction;
  var passwordValidate = AutovalidateMode.onUserInteraction;

  ///This function is used to clear all the data
  void clearAllData() {
    emailTextController.clear();
    passwordTextController.clear();
  }

  ///This function is used to login with email
  Future doLoginEmail(context) async {
    setLoader(true);

    ///This type of data is used for pass data in Map<String, dynamic> methode
    Map<String, dynamic> data = {
      'email': emailTextController.text,
      'password': passwordTextController.text,
      'device_id': "device_id",
      'device_token': "device_token",
      'device_type': 'android',
    };
    await loginAPIApi.doLogin(data).then((value) {
      setLoader(false);
      final parsed = json.decode(value.toString());
      if (parsed['status'] == true) {
        setLoader(false);
        // emailTextController.clear();
        // passwordTextController.clear();
        ///This is used to store the data in the local storage
        AppStorage.storeToken(parsed['data']['token'].toString());
        AppStorage.storeRecovery(
            parsed['data']['me']['recovery_code_status'].toString());
        AppStorage.storeUserName(parsed['data']['me']['user_name'].toString());
        AppStorage.storeUserEmail(parsed['data']['me']['email'].toString());
        AppStorage.storeTwofa(parsed['data']['me']['tfa'].toString());
        AppStorage.storeProfileImage(
            parsed['data']['me']['profile_image'].toString());
        AppStorage.storeLogged(true);
         print('objectgetLogged${AppStorage.getLogged()}');
        ///This is used to show the toast message
        CustomToast.show(
          msg: parsed['message'].toString(),
          context: context,
        );

        ///This is used to check the 2fa Google status
        if (parsed['data']['me']['tfa'].toString() == "google") {
          Future.delayed(Duration.zero).whenComplete(() {
            // googleVerificationBottomSheet(context: context);
          });

          ///This is used to check the 2fa Email status
        }
        else if (parsed['data']['me']['tfa'].toString() == "email") {
          Future.delayed(Duration.zero).whenComplete(() {
            // emailVerificationBottomSheet(context: context);
          });
        }
        ///This is used for the normal login
        else {
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => const SecurityView()));
        }
        notifyListeners();
      } else {
        var errorMessage = "";
        List<String> keyList = <String>[
          'email',
          'password',
          'device_id',
          'device_token',
          'device_type',
          'error',
        ];
        for (var key in keyList) {
          if (parsed['data'].toString().contains(key)) {
            errorMessage += parsed['data'][key]
                .toString()
                .replaceAll('[', '')
                .replaceAll(']', '');
          }
        }
        if (parsed['status'] == false &&
            parsed['message'] == 'Email address not verified') {
          CustomToast.show(
            msg: parsed['message'].toString(),
            context: context,
          );
          // registerVerificationBottomSheet(context: context, isLogin: true);
        } else {
          CustomToast.show(
            msg: errorMessage,
            context: context,
          );
          // customErrorDialog(errorMessage, context);
        }
      }
    }).catchError((e) {
      setLoader(false);
      CustomToast.show(
        msg: e.toString(),
        context: context,
      );
      // customErrorDialog(e.toString(), context);
    });
  }

  String languageArrayIndex = '';

  Future<void> changeLanguage(
      BuildContext context, int languageArrayIndex) async {
    switch (languageArrayIndex) {
      case 0:
        // English
        await context.setLocale(LocalizationEnum.ENGLISH.translate!);
        break;
      case 1:
        // Azerbaijan
        await context.setLocale(LocalizationEnum.TURKCE.translate!);
        break;
    }
    notifyListeners();
  }

}

class LanguageDeatils {
  final String? name,
      image;

  LanguageDeatils({
    required this.name,
    required this.image,
  });
}