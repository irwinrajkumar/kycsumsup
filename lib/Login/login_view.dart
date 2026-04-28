// ignore_for_file: avoid_print

import 'dart:io';
import 'package:delayed_display/delayed_display.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Colors/colors.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Images/Images/Welcome_Images.dart';
import 'package:kycsumsup/Utils/Custom%20Widgets/Custom%20Button/custom_button.dart';
import 'package:kycsumsup/Utils/Custom%20Widgets/Custom%20Loader/custom%20loader.dart';
import 'package:kycsumsup/Utils/Custom%20Widgets/Custom%20Text/custom_Text.dart';
import 'package:kycsumsup/Utils/CustomOverAllView/Custom%20TextFormField/customTextFormField.dart';
import 'package:kycsumsup/Utils/LocalUsage/validation.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'login_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // LoginController? _loginController;
  LoginController loginController = LoginController();
  // GlobalKey<FormState> loginKey = GlobalKey<FormState>();
  final loginKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).whenComplete(
          () async {
        final loginController = Provider.of<LoginController>(
            context, listen: false);
      },
    );
    if (Platform.isAndroid) {
      loginController.deviceType = 'android';
    } else if (Platform.isIOS) {
      loginController.deviceType = 'ios';
    }
  }





  @override
  void dispose() {
    super.dispose();
    print('sdvsdfsf');
    loginController.clearAllData();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginController>(
        builder: (context, loginController, child) {
      return Scaffold(
        backgroundColor: AppColour.backgroundColor,
        body: DelayedDisplay(
          delay: const Duration(milliseconds: 1),
          child: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(AppWelcomeIcons.splashScreen),
                        fit: BoxFit.cover)),
              ),
              SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(width: 40.sp),
                        CustomText(
                          label: "login".tr(),
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                        ),
                        SizedBox(width: 40.sp),
                        GestureDetector(
                          onTap: () {
                            // languageBottomSheet(context);
                          },
                          child: SvgPicture.asset(
                            AppWelcomeIcons.language,
                            height: 25.sp,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15.sp),
                    Padding(
                      padding: EdgeInsets.all(15.sp),
                      child: loginWithEmail(loginController: loginController),
                    ),
                  ],
                ),
              ),
              CustomLoader(isloading: loginController.isLoading)
            ],
          ),
        ),
      );
    });
  }

  ///This is the login with email
  loginWithEmail({required LoginController loginController}) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Form(
        key: loginKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextFieldWidget(
              line: 1,
              lable: "email_address".tr(),
              lableTwo: " *",
              controller: loginController.emailTextController,
              node: loginController.emailNode,
              hintText: "email_address_hint".tr(),
              onValidate: (val) => AppValidations().email(val?.trim() ?? ""),
              readOnly: false,
            ),
            SizedBox(
              height: 15.sp,
            ),
            CustomTextFieldWidget(
              line: 1,
              lable: "password".tr(),
              lableTwo: " *",
              controller: loginController.passwordTextController,
              node: loginController.passwordNode,
              hintText: "password_hint".tr(),
              obscure: !loginController.isPassword,
              suffixIcon: IconButton(
                  splashColor: Colors.transparent,
                  onPressed: () {
                    loginController.isPasswordFunc(loginController.isPassword);
                  },
                  icon: Icon(
                    loginController.isPassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 18.sp,
                  )),
              onValidate: (val) => AppValidations().loginPassword(val ?? ""),
              readOnly: false,
            ),
            SizedBox(
              height: 15.sp,
            ),
            CustomButton(
              label: "Login",
              onTap: () {
                if (loginKey.currentState!.validate()) {
                  loginController.doLoginEmail(context);
                }
              },
            ),
            SizedBox(
              height: 15.sp,
            ),
            Align(
              alignment: Alignment.center,
              child: CustomLinkText(
                label: "dont_have_an_account".tr(),
                labelTwo: 'register'.tr(),
                fontWeightOne: FontWeight.w400,
                onTap: TapGestureRecognizer()
                  ..onTap = () {
                    // googleVerificationBottomSheet(context: context);
                    loginController.emailTextController.clear();
                    loginController.passwordTextController.clear();
                    // Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //         builder: (context) => const RegisterScreen()));
                  },
                textColour: AppColour.termsTextColor,
                fontSize: 16.sp,
                textColorOne: AppColour.textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              height: 15.sp,
            ),
            Align(
              alignment: Alignment.center,
              child: CustomLinkText(
                label: "",
                labelTwo: '${'forgot_password'.tr()}?',
                fontWeightOne: FontWeight.w400,
                onTap: TapGestureRecognizer()
                  ..onTap = () {
                    // Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //         builder: (context) => const ForgotPasswordOne()));
                  },
                textColour: AppColour.termsTextColor,
                fontSize: 16.sp,
                textColorOne: AppColour.buttonColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

///filter bottomSheet
// Future<void> languageBottomSheet(
//     BuildContext context, LoginController loginController) async {
//   showModalBottomSheet(
//     // isDismissible: false,
//     isScrollControlled: true,
//     context: context,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.only(
//         topLeft: Radius.circular(20.sp),
//         topRight: Radius.circular(20.sp),
//       ),
//     ),
//     backgroundColor: AppColour.backgroundColor,
//     builder: (context) => Consumer<LoginController>(
//       builder: (context, provider, _) => Padding(
//           padding: MediaQuery.of(context).viewInsets,
//           child: SizedBox(
//             // height: 48.h,
//             child: SingleChildScrollView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.all(15.sp),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         CustomText(
//                           label: 'select_language'.tr(),
//                           fontWeight: FontWeight.w500,
//                           fontSize: 16.sp,
//                         ),
//                         GestureDetector(
//                             onTap: () {
//                               Navigator.pop(context);
//                             },
//                             child: SvgPicture.asset(
//                               BasicsIcons.close,
//                             )),
//                       ],
//                     ),
//                   ),
//                   DottedLine(
//                     dashLength: 25.sp,
//                     lineThickness: 5.5.sp,
//                     dashColor: AppColour.profileDividerLineColor,
//                   ),
//                   Padding(
//                     padding: EdgeInsets.only(
//                         left: 15.sp, right: 15.sp, top: 5.sp, bottom: 5.sp),
//                     child: Container(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.symmetric(vertical: 0.h),
//                             child: FormWidget(
//                                 label: "",
//                                 lableTwo: '',
//                                 isRequire: false,
//                                 boxBorder: Border.all(
//                                     color: AppColour.textFieldBorderColor),
//                                 child: DropdownButtonHideUnderline(
//                                   child: DropdownButton(
//                                     dropdownColor: AppColour.textFieldColor,
//                                     hint: CustomText(
//                                       label: "all".tr(),
//                                     ),
//                                     elevation: 4,
//                                     borderRadius: BorderRadius.circular(15),
//                                     value:
//                                         loginController.selectLauguage.isEmpty
//                                             ? null
//                                             : loginController.selectLauguage,
//                                     onChanged: (value) {
//                                       if (value != null) {
//                                         loginController.selectLauguage =
//                                             value.toString();
//
//                                         print("swswswsw" + value.toString());
//
//                                         if (value.toString() == "English") {
//                                           loginController.changeLanguage(
//                                               context, 0);
//
//                                           AppStorage().save(
//                                               key: 'setlang', value: 'en');
//                                         } else {
//                                           loginController.changeLanguage(
//                                               context, 1);
//                                           AppStorage().save(
//                                               key: 'setlang', value: 'az');
//                                         }
//                                         loginController.notifyListeners();
//
//                                         Navigator.of(context).pop();
//                                       }
//                                     },
//                                     items: loginController.lauguageList
//                                         .map((item) {
//                                       return DropdownMenuItem<dynamic>(
//                                           value: item.name,
//                                           child: Row(
//                                             children: [
//                                               SvgPicture.asset(
//                                                 item.image.toString(),
//                                                 width: 25,
//                                                 height: 25,
//                                               ),
//                                               SizedBox(
//                                                 width: 1.w,
//                                               ),
//                                               CustomNormalText(
//                                                 label: item.name.toString(),
//                                                 fontSize: 16.sp,
//                                                 fontWeight: FontWeight.w400,
//                                                 textColour:
//                                                     AppColour.whiteTextColor,
//                                               )
//                                             ],
//                                           ));
//                                     }).toList(),
//                                   ),
//                                 )),
//                           ),
//                           SizedBox(
//                             height: 15.sp,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     height: 20.sp,
//                   )
//                 ],
//               ),
//             ),
//           )),
//     ),
//   );
// }
