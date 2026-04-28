// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
class CustomLoader extends StatelessWidget {
  final bool isloading;
  const CustomLoader({super.key, required this.isloading});

  @override
  Widget build(BuildContext context) {
    if (!isloading) return const SizedBox.shrink(); // Don't render if not loading

    return Positioned.fill( // Full screen overlay
      child: Container(
        color: Colors.black.withOpacity(0.7), // Black with transparency
        child: Center(
          child: SizedBox(
            height: 30.sp,
            width: 30.sp,
            child: Image.asset("assets/Loader Gif/vristopay-loader-white.gif"),
          ),
        ),
      ),
    );
  }
}

// class CustomLoader extends StatelessWidget {
//   final bool isloading;
//   const CustomLoader({super.key, required this.isloading});
//
//   @override
//   Widget build(BuildContext context) {
//     return Visibility(
//         visible: isloading,
//         child:Center(
//             child: SizedBox(
//                 height: 30.sp,
//                 width: 30.sp,
//                 child: Image.asset(
//                     "assets/Loader Gif/vristopay-loader-white.gif"))),
//     );
//   }
// }

class CustomInternetLoader extends StatelessWidget {
  final bool isinternetloading;
  const CustomInternetLoader({super.key, required this.isinternetloading});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isinternetloading,
      child:Center(
          child: SizedBox(
              height: 30.sp,
              width: 30.sp,
              child: Image.asset(
                  "assets/Loader Gif/vristopay-loader-white.gif"))),
    );
  }
}