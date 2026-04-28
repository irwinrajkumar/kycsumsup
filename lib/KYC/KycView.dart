// ignore_for_file: avoid_print, file_names
import 'dart:async';
import 'package:delayed_display/delayed_display.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_idensic_mobile_sdk_plugin/flutter_idensic_mobile_sdk_plugin.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kycsumsup/KYC/KycController.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Colors/colors.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Images/Images/Welcome_Images.dart';
import 'package:kycsumsup/Utils/Custom%20Widgets/Custom%20Button/custom_button.dart';
import 'package:kycsumsup/Utils/Custom%20Widgets/Custom%20Text/custom_Text.dart';
import 'package:kycsumsup/Utils/CustomOverAllView/customViewOverAllPage.dart';
import 'package:kycsumsup/Utils/CustomOverAllView/customoverallview_controller.dart';
import 'package:kycsumsup/Utils/LocalUsage/internet_controller.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:url_launcher/url_launcher.dart';

class KycView extends StatefulWidget {
  const KycView({super.key});

  @override
  State<KycView> createState() => _KycViewState();
}

class _KycViewState extends State<KycView> {
  var useDismissTimer = false;
  var useApplicantConf = false;
  var usePreferredDocumentDefinitions = false;
  var useDisableAnalytics = false;
  var useCustomStrings = false;
  var useCustomTheme = false;
  var useDisableAutoCloseOnApprove = true;

  KycController controller = KycController();

  SNSMobileSDK? snsMobileSDK;

  void launchSDK() async {
    final String accessToken = controller.kycAccessToken;

    Future<String> onTokenExpiration() async {
      return Future<String>.delayed(
          const Duration(seconds: 2), () => "your_new_access_token");
    }

    final builder = SNSMobileSDK.init(accessToken, onTokenExpiration);

    setupOptionalHandlers(builder);
    setupTheme(builder);

    snsMobileSDK =
        builder.withLocale(const Locale("en")).withDebug(true).build();

    await snsMobileSDK!.launch();
  }

  void setupOptionalHandlers(SNSMobileSDKBuilder builder) {
    if (useApplicantConf) {
      builder
          .withApplicantConf({"email": "test@test.com", "phone": "123456789"});
    }

    if (usePreferredDocumentDefinitions) {
      builder.withPreferredDocumentDefinitions({
        "IDENTITY": {"idDocType": "PASSPORT", "country": "USA"} /*,*/
        // "IDENTITY2": {"idDocType": "DRIVERS", "country": "FRA"}
      });
    }

    if (useDisableAnalytics) {
      builder.withAnalyticsEnabled(false);
    }

    if (useCustomStrings) {
      builder.withStrings({"sns_general_poweredBy": "Custom watermark"});
    }

    if (useDisableAutoCloseOnApprove) {
      builder.withAutoCloseOnApprove(0);
    }

    void onStatusChanged(
        SNSMobileSDKStatus newStatus, SNSMobileSDKStatus prevStatus) {
      print("onStatusChanged: $prevStatus -> $newStatus");

      // Just to show how dismiss() method works
      if (useDismissTimer && prevStatus == SNSMobileSDKStatus.Ready) {
        Timer(const Duration(seconds: 10), () {
          //After complete KYC page dismissed here
          snsMobileSDK?.dismiss();
        });
      }
    }

    void onEvent(SNSMobileSDKEvent event) {
      // Use a single print statement to output multiple lines for better readability
      if (event.payload['eventName']?.toString().contains("dismiss") ?? false) {
        controller.getKycDetails(context);
      }
    }

    Future<SNSActionResultHandlerReaction> onActionResult(
        SNSMobileSDKActionResult result) {
      print("onActionResult ---------------------------------- start");
      print("onActionResult: $result");
      print("onActionResult ---------------------------------- end");

      // you must return a `Future` that in turn should be completed with a value of `SNSActionResultHandlerReaction` type
      // you could pass `.Cancel` to force the user interface to close, or `.Continue` to proceed as usual
      return Future.value(SNSActionResultHandlerReaction.Continue);
    }

    builder.withHandlers(
        onStatusChanged: onStatusChanged,
        onActionResult: onActionResult,
        onEvent: onEvent);
  }

  void setupTheme(SNSMobileSDKBuilder builder) {
    if (!useCustomTheme) {
      return;
    }

    builder.withTheme({
      "universal": {
        "fonts": {
          "assets": [
            // refers to the ttf/otf files (ios needs them to register fonts before they could be used)
            {"name": "Scriptina", "file": "assets/fonts/SCRIPTIN.ttf"},
            {
              "name": "Caslon Antique",
              "file": "assets/fonts/Caslon Antique.ttf"
            },
            {"name": "Requiem", "file": "assets/fonts/Requiem.ttf"},
            {"name": "DAGGERSQUARE", "file": "assets/fonts/DAGGERSQUARE.otf"},
            {"name": "Plasma Drip (BRK)", "file": "assets/fonts/plasdrip.ttf"}
          ],
          "headline1": {
            "name": "Scriptina",
            // use ttf's `Full Name` or the name of any system font installed, or omit the key to keep the default font-face
            "size": 40
            // in points
          },
          "headline2": {"size": 22},
          "subtitle1": {"name": "DAGGERSQUARE", "size": 20},
          "subtitle2": {"name": "Plasma Drip (BRK)", "size": 18},
          "body": {"name": "Caslon Antique", "size": 16},
          "caption": {"name": "Requiem", "size": 12}
        },
        "images": {
          "iconMail": "assets/img/mail-icon.png",
          // either an image name or a path to the image (the size in points equals the size in pixels)
          "iconClose": {
            "image": "assets/img/cross-icon.png",
            "scale": 3,
            // adjusts the "logical" size (in points), points=pixels/scale
            "rendering": "template"
            // "template" or "original"
          },
          "verificationStepIcons": {
            "identity": {"image": "assets/img/robot-icon.png", "scale": 3},
          }
        },
        "colors": {
          "navigationBarItem": {
            "light": "#FF000080", // #RRGGBBAA - white with 50% alpha
            "dark": "0x80FF0000" // 0xAARRGGBB - white with 50% alpha
          },
          "alertTint": "#FF000080",
          // sets both light and dark to the same color
          "backgroundCommon": {"light": "#FFFFFF", "dark": "#1E232E"},
          "backgroundNeutral": {
            "light": "#A59A8630" // keeps default `dark`
          },
          "backgroundInfo": {"light": "#9E95C0"},
          "backgroundSuccess": {"light": "#749C6F30"},
          "backgroundWarning": {"light": "#F1BE4F30"},
          "backgroundCritical": {"light": "#BB362A30"},
          "contentLink": {"light": "#DD8B35"},
          "contentStrong": {"light": "#4F4945"},
          "contentNeutral": {"light": "#7F877B"},
          "contentWeak": {"light": "#A59A86"},
          "contentInfo": {"light": "#1B1F4E"},
          "contentSuccess": {"light": "#749C6F"},
          "contentWarning": {"light": "#F1BE4F"},
          "contentCritical": {"light": "#BB362A"},
          "primaryButtonBackground": {"light": "#558387"},
          "primaryButtonBackgroundHighlighted": {"light": "#44696B"},
          "primaryButtonBackgroundDisabled": {"light": "#8AA499"},
          "primaryButtonContent": {"light": "#fff"},
          "primaryButtonContentHighlighted": {"light": "#fff"},
          "primaryButtonContentDisabled": {"light": "#fff"},
          "secondaryButtonBackground": {},
          "secondaryButtonBackgroundHighlighted": {"light": "#8AA499"},
          "secondaryButtonBackgroundDisabled": {},
          "secondaryButtonContent": {"light": "#558387"},
          "secondaryButtonContentHighlighted": {"light": "#fff"},
          "secondaryButtonContentDisabled": {"light": "#8AA499"},
          "cameraBackground": {"light": "#222"},
          "cameraContent": {"light": "#D2C5A5"},
          "fieldBackground": {"light": "#F9F1CB80"},
          "fieldBorder": {},
          "fieldPlaceholder": {"light": "#8F8376"},
          "fieldContent": {"light": "#32302F"},
          "fieldTint": {"light": "#558387"},
          "listSeparator": {"light": "#8F837680"},
          "listSelectedItemBackground": {"light": "#D2C5A580"},
          "bottomSheetHandle": {"light": "#8AA499"},
          "bottomSheetBackground": {"light": "#FFFFFF", "dark": "#4F4945"}
        }
      },
      "ios": {
        "metrics": {
          "commonStatusBarStyle": "default",
          "activityIndicatorStyle": "medium",
          "screenHorizontalMargin": 16,
          "buttonHeight": 48,
          "buttonCornerRadius": 8,
          "buttonBorderWidth": 1,
          "cameraStatusBarStyle": "default",
          "fieldHeight": 48,
          "fieldCornerRadius": 0,
          "viewportBorderWidth": 8,
          "bottomSheetCornerRadius": 16,
          "bottomSheetHandleSize": {"width": 36, "height": 4},
          "verificationStepCardStyle": "filled",
          "supportItemCardStyle": "filled",
          "documentTypeCardStyle": "filled",
          "selectedCountryCardStyle": "bordered",
          "cardCornerRadius": 16,
          "cardBorderWidth": 2,
          "listSectionTitleAlignment": "natural"
        }
      }
    });
  }

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() async {
      controller = Provider.of<KycController>(context, listen: false);
      controller.getKycAccessToken(context).whenComplete(() {
        controller.getKycDetails(context);
      });
    });
    super.initState();
  }

  CustomOverAllViewController overAllController = CustomOverAllViewController();

  @override
  Widget build(BuildContext context) {
         return Consumer3<KycController,CustomOverAllViewController,NetworkProvider>(
      builder: (context, value, customOverAllViewController,value3, child) {
        controller = value;
        if(value3.networkStatus == NetworkStatus.disconnected){
          return  Center(
              child:
              Column(mainAxisAlignment: MainAxisAlignment.center,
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
              )


          );
        }
        return CustomOverAllView(
            controller: overAllController,
            loader: controller.isLoading,
            appBarName: "kyc_verification".tr(),
            showBackButton: true,
            showThemeButton: true,
            child: DelayedDisplay(
              delay: const Duration(milliseconds: 1),
              child: Padding(
                padding: EdgeInsets.only(left: 4.w, right: 4.w),
                child: controller.isKycVerified ? kycFinishedView : kycView,
              ),
            ));
      },
    );
  }

  Widget get kycView {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 8.h,
        ),
        SvgPicture.asset(
          "assets/Security Images/kyc.svg",
          width: 70.sp,
          height: 70.sp,
        ),
        SizedBox(
          height: 4.h,
        ),
        CustomNormalText(
          label: "to_secure_acc".tr(),
          fontWeight: FontWeight.w400,
          textColour: AppColour.whiteTextColor,
          fontSize: 16.sp,
        ),

        SizedBox(
          height: 4.h,
        ),
        AnimationButton(
          label: 'start_verification'.tr(),
          color: AppColour.buttonColor,
          width: 60.w,
          onTap: () async {
            print('showKYCDisclosureDialog');
            showKYCDisclosureDialog(context);
          },
        ),
      ],
    );
  }

  void deleteBank() {
    showDialog(
        context: context,
        builder: (context) => StatefulBuilder(
              builder: (context, setState) => AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(15.sp))),
                title: Center(
                  child: Text(
                    'alert',
                    style: TextStyle(
                        fontSize: 18.sp,
                        color: Colors.red,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                content: Text('bank_account_delete'.tr()),
                actions: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomButton(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          width: 35.w,
                          label: "no".tr()),
                      SizedBox(
                        width: 1.w,
                      ),
                      CustomButton(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          width: 35.w,
                          label: "yes".tr()),

                    ],
                  ),
                ],
              ),
            ));
  }

  void _launchInWebView(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.inAppBrowserView, // Opens in the app
      );
    } else {
      throw 'could_not_launch $url';
    }
  }

  void showKYCDisclosureDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent closing without consent
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColour.backgroundColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.sp))),
          title: CustomNormalText(
            label: "privacy_disclosure".tr(),
            fontWeight: FontWeight.w600,
            textColour: AppColour.whiteTextColor,
            fontSize: 18.sp,
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomNormalText(
                  label: "privacy_disclosure_1".tr(),
                  fontWeight: FontWeight.w600,
                  textColour: AppColour.whiteTextColor,
                  fontSize: 14.sp,
                ),
                const SizedBox(height: 10),
                CustomNormalText(
                  label: "privacy_disclosure_2".tr(),
                  fontWeight: FontWeight.w600,
                  textColour: AppColour.whiteTextColor,
                  fontSize: 14.sp,
                ),
                const SizedBox(height: 10),
                CustomNormalText(
                  label: "privacy_disclosure_3".tr(),
                  fontWeight: FontWeight.w600,
                  textColour: AppColour.whiteTextColor,
                  fontSize: 14.sp,
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    _launchInWebView(
                        "https://sumsub.com/privacy-notice-service/");
                  },
                  child: const CustomNormalText(
                    label: "privacy_disclosure_4",
                    fontWeight: FontWeight.w400,
                    textColour: AppColour.buttonColor,
                    // fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  child: Text(
                    "cancel".tr(),
                    style: const TextStyle(
                      color: AppColour.redTextColor,
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    // Optionally, redirect user if they decline
                  },
                ),
                CustomButton(
                  width: 30.w,
                  label: "agree".tr(),
                  onTap: () {
                    Navigator.of(context).pop();
                    //     accessToken = controller.kycAccessToken;
                    launchSDK();
                  },
                )
              ],
            ),
          ],
        );
      },
    );
  }

  Widget get kycFinishedView {
    return Column(
      children: [
        SizedBox(
          height: 8.h,
        ),
        SvgPicture.asset(
          "assets/Security Images/kycVerified.svg",
          width: 60.sp,
          height: 60.sp,
        ),
        SizedBox(
          height: 4.h,
        ),
        CustomNormalText(
          label: "kyc_completed".tr(),
          fontWeight: FontWeight.w400,
          textColour: AppColour.whiteTextColor,
          fontSize: 16.sp,
        ),

        SizedBox(
          height: 4.h,
        ),
        CustomNormalText(
          label: "enjoy_full_access".tr(),
          fontWeight: FontWeight.w400,
          textColour: AppColour.whiteTextColor,
          fontSize: 16.sp,
        ),
        SizedBox(
          height: 4.h,
        ),
      ],
    );
  }
}
