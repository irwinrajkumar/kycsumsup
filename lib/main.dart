import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:kycsumsup/KYC/KycController.dart';
import 'package:kycsumsup/Kyc_main_view.dart';
import 'package:kycsumsup/Login/login_controller.dart';
import 'package:kycsumsup/Login/login_view.dart';
import 'package:kycsumsup/Utils/CustomOverAllView/customoverallview_controller.dart';
import 'package:kycsumsup/Utils/LocalUsage/LocalizationManager.dart';
import 'package:kycsumsup/Utils/LocalUsage/internet_controller.dart';

import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:theme_provider/theme_provider.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light),
  );


  //runApp(const MyApp());
  runApp(
    EasyLocalization(
        supportedLocales: LocalizationManager.instance.supportedLocales,
        path: LocalizationManager.instance.localePath!,
        startLocale: LocalizationEnum.ENGLISH.translate,
        fallbackLocale: const Locale('en'),
        child:  const MyApp()),
  );
}




//Main App
class MyApp extends StatelessWidget {
  const MyApp({super.key});


// This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        /// network controller
        ChangeNotifierProvider<NetworkProvider>(
            create: (context) => NetworkProvider()),
        /// KycController Controller
        ChangeNotifierProvider<KycController>(
            create: (context) => KycController()),
        /// LoginController Controller
        ChangeNotifierProvider<LoginController>(
            create: (context) => LoginController()),
        /// CustomOverAllViewController Controller
        ChangeNotifierProvider<CustomOverAllViewController>(
            create: (context) => CustomOverAllViewController()),
      ],
      builder: (context, child) {
        return ThemeProvider(
          saveThemesOnChange: true,
          defaultThemeId: "dark",
          //loadThemeOnInit: true,
          themes: [
            AppTheme(
              id: "light",
              description: "Light Theme",
              data: ThemeData.light(),
            ),
            AppTheme(
              id: "dark",
              description: "Dark Theme",
              data: ThemeData.dark(),
            ),
          ],
          onInitCallback: (controller, previousTheme) async {
            String? savedTheme = await previousTheme;
            if (savedTheme != null) {
              controller.setTheme(savedTheme);
            } else {
              Brightness platformBrightness = SchedulerBinding
                  .instance.platformDispatcher.platformBrightness;

              if (platformBrightness == Brightness.dark) {
                const SystemUiOverlayStyle(
                  statusBarColor: Colors.white24,
                  statusBarIconBrightness: Brightness.dark,
                  statusBarBrightness: Brightness.light,
                );
              } else {
                const SystemUiOverlayStyle(
                  statusBarColor: Colors.black26,
                  statusBarIconBrightness: Brightness.dark,
                  statusBarBrightness: Brightness.light, // For iOS (dark icons)
                );
              }
              controller.forgetSavedTheme();
            }
          },
          onThemeChanged: (oldTheme, newTheme) {
            if (newTheme.id == 'light') {
              debugPrint('Light');
              const SystemUiOverlayStyle(
                statusBarColor: Colors.black26,
                statusBarIconBrightness: Brightness.light,
                statusBarBrightness: Brightness.dark,
              );
            }
            else if (newTheme.id == 'dark') {
              debugPrint('Dark');
              const SystemUiOverlayStyle(
                statusBarColor: Colors.white24,
                statusBarIconBrightness: Brightness.light,
                statusBarBrightness: Brightness.dark,
              );
            }
          },
          child: ThemeConsumer(
            child: Builder(
              builder: (context) {
                SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
                  statusBarBrightness:
                  ThemeProvider.themeOf(context).id == 'light'
                      ? Brightness.dark
                      : Brightness.light,
                ));
                return ResponsiveSizer(builder: (p0, p1, p2) {
                  return MaterialApp(
                    localizationsDelegates: context.localizationDelegates,
                    supportedLocales: context.supportedLocales,
                    locale: context.locale,
                    debugShowCheckedModeBanner: false,
                    title: 'kycsumsub',
                    theme: ThemeData(
                      fontFamily: "Manrope",
                    ),
                    home:  const LoginScreen(),
                  );
                });
              },
            ),
          ),
        );
      },
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
Future<void> saveLoginState(bool isLoggedIn) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLoggedIn', isLoggedIn);
}
