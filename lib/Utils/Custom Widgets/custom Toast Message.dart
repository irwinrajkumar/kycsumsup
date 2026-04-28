

import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/components/toast_card.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Colors/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'dart:ui';
import 'Custom Text/custom_Text.dart';

class CustomToast {
  static void show({
    required String msg,
    required BuildContext context,
    Duration duration = const Duration(seconds: 4),
    Alignment alignment = Alignment.topCenter,
  }) {
    OverlayState? overlayState = Overlay.of(context);
    late OverlayEntry overlayEntry;

    // Create a StatefulWidget for animation
    Widget toastWidget = _ToastWithAnimation(
      msg: msg,
      alignment: alignment,
    );

    overlayEntry = OverlayEntry(
      builder: (context) => Align(
        alignment: alignment,
        child: toastWidget,
      ),
    );

    overlayState.insert(overlayEntry);

    // Remove the overlay after the duration
    Future.delayed(duration).then((_) {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }

  showErrorToast({required BuildContext context, required String msg}) {
    DelightToastBar delightToastBar = DelightToastBar(
      autoDismiss: true,
      position: DelightSnackbarPosition.top,
      builder: (context) =>
          ToastCard(
            color: Colors.red,
            leading: const Icon(
              Icons.cancel_outlined,
              color: Colors.white,
              size: 28,
            ),
            title: Text(
              msg,
              style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: Colors.white
              ),
            ),
          ),
    );
    delightToastBar.show(context);
    Future.delayed(const Duration(milliseconds: 2000)).whenComplete(() {
      delightToastBar.remove();
    });
  }
}

class _ToastWithAnimation extends StatefulWidget {
  final String msg;
  final Alignment alignment;

  const _ToastWithAnimation({
    required this.msg,
    required this.alignment,
  });

  @override
  __ToastWithAnimationState createState() => __ToastWithAnimationState();
}

class __ToastWithAnimationState extends State<_ToastWithAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: -5.0, end: 5.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
      child: Material(
        color: Colors.transparent,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(_animation.value, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15.0),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                  child: Container(
                    padding: EdgeInsets.all(15.sp),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: AppColour.containerBorderColor, width: 2.0),
                      borderRadius: BorderRadius.circular(16.0),
                      gradient: const LinearGradient(
                        stops: [0.2, 0.5, 0.8],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColour.gradientColorOne,
                          AppColour.gradientColorOne,
                          AppColour.gradientColorTwo,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10.0,
                          offset: const Offset(0, 5.0),
                        ),
                      ],
                    ),
                    child:  CustomNormalText(
                      label: widget.msg,
                      fontWeight: FontWeight.w400,
                      textColour: AppColour.greyTextColor,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}


