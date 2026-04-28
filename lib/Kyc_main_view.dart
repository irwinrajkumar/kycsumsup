// ignore_for_file: avoid_print, use_build_context_synchronously

import 'package:delayed_display/delayed_display.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kycsumsup/KYC/KycController.dart';
import 'package:kycsumsup/KYC/KycView.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Colors/colors.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Images/Images/Basics_Images.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Images/Images/Welcome_Images.dart';
import 'package:kycsumsup/Utils/CustomOverAllView/customViewOverAllPage.dart';
import 'package:kycsumsup/Utils/CustomOverAllView/customoverallview_controller.dart';
import 'package:kycsumsup/Utils/LocalUsage/internet_controller.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../Utils/Custom Widgets/Custom Text/custom_Text.dart';

class SecurityView extends StatefulWidget {
  const SecurityView({super.key});

  @override
  State<SecurityView> createState() => _SecurityViewState();
}

class _SecurityViewState extends State<SecurityView> {
  CustomOverAllViewController overAllController = CustomOverAllViewController();

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).whenComplete(
      () {
        // securityController =
        //     Provider.of<SecurityController>(context, listen: false);
        // securityController!.securityStatus(context: context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<KycController, CustomOverAllViewController,
            NetworkProvider>(
        builder:
            (context, kycController, overAllController, value3, child) {
      if (value3.networkStatus == NetworkStatus.disconnected) {
        return Center(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppWelcomeIcons.networkIssueIcon,
              height: 60.sp,
            ),
            SizedBox(
              height: 15.sp,
            ),
            CustomText(
              label: "no_internet".tr(),
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
            ),
            SizedBox(
              height: 15.sp,
            ),
            CustomNormalText(
              label: "something_wrong_with_your_connection".tr(),
              fontWeight: FontWeight.w600,
              textColour: AppColour.greyTextColor,
              fontSize: 14.sp,
            ),
            CustomNormalText(
              label: "please_check_and_try_again".tr(),
              fontWeight: FontWeight.w600,
              textColour: AppColour.greyTextColor,
              fontSize: 14.sp,
            ),
          ],
        ));
      }
      return CustomOverAllView(
          controller: overAllController,
          loader: kycController.isLoading,
          appBarName: "security".tr(),
          showBackButton: true,
          showThemeButton: true,
          child: DelayedDisplay(
            delay: const Duration(milliseconds: 1),
            child: Column(children: [

              SizedBox(
                height: 15.sp,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const KycView())).then((value) {
                    kycController.getKycDetails(context);
                  });
                },
                child: Center(
                  child: securityContainer(
                    context: context,
                    child: Padding(
                      padding: EdgeInsets.all(10.sp),
                      child: Column(
                        children: [
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SvgPicture.asset(
                                AppSecurityIcons.kycVerification,
                                height: 3.h,
                              ),
                              Expanded(
                                child: CustomText(
                                  label: "kyc_verification".tr(),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16.5.sp,
                                ),
                              ),
                              SizedBox(
                                width: 10.w,
                              ),
                              Container(
                                  padding: EdgeInsets.all(10.sp),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: AppColour.buttonColor, width: 2),
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(
                                        12.sp,
                                      ))),
                                  child: CustomNormalText(
                                    label:
                                        'KYC',
                                    fontWeight: FontWeight.w600,
                                    textColour: AppColour.whiteTextColor,
                                    fontSize: 16.sp,
                                  ))
                            ],
                          ),
                          SizedBox(
                            height: 15.sp,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: CustomNormalText(
                              label: "kyc_verification_text".tr(),
                              fontWeight: FontWeight.w400,
                              textColour: AppColour.greyTextColor,
                              fontSize: 15.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ]),
          ));
    });
  }

  Widget securityContainer(
      {required BuildContext context, required Widget child}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColour.containerBorderColor, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(
            15.sp,
          ))),
      child: child,
    );
  }

  Widget securityButtonItem(
      {required BuildContext context, required Widget child}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColour.containerBorderColor, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(
            15.sp,
          ))),
      child: child,
    );
  }
}
