// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Colors/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class CustomButton extends StatelessWidget {
  final void Function()? onTap;
  final double? width;
  final Gradient? gradientColour;
   final String label;

  const CustomButton(
      {super.key,
      this.onTap,
      this.width,
      this.gradientColour,
       required this.label,
       });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 5.5.h,
        width: width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25.sp),
            gradient: gradientColour,
          color: AppColour.buttonColor,
        ),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
                fontSize: 16.5.sp,
                fontWeight: FontWeight.w400,
                color: AppColour.whiteTextColor),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class CustomDarkButton extends StatelessWidget {
  final void Function()? onTap;
  final double? width;
  final Gradient? gradientColour;
  final String label;

  const CustomDarkButton(
      {super.key,
        this.onTap,
        this.width,
        this.gradientColour,
        required this.label,
      });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 5.5.h,
        width: width,
        decoration: BoxDecoration(
            border:
            Border.all(color: AppColour.buttonColor, width: 5.sp),
          borderRadius: BorderRadius.circular(25.sp),
          gradient: gradientColour,
            ),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
                fontSize: 16.5.sp,
                fontWeight: FontWeight.w400,
                color: AppColour.whiteTextColor),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class AnimationButton extends StatefulWidget {
  final void Function()? onTap;
  final double width;
  final double? fontSize;
  final String label;
  final Color color;
  final Widget? navigationPage;

  const AnimationButton({
    super.key,
    this.fontSize,
    required this.width,
    required this.label,
    required this.color,
    this.navigationPage,
    this.onTap,
  });

  @override
  _AnimationButtonState createState() => _AnimationButtonState();
}

class _AnimationButtonState extends State<AnimationButton> {
  bool _isBouncing = false;

  void _onTap() {
    setState(() {
      _isBouncing = true;
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _isBouncing = false;
      });
    });
    Future.delayed(const Duration(milliseconds: 250), () {
      if (widget.navigationPage != null) {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => widget.navigationPage!));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _onTap();
        widget.onTap!();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: _isBouncing
            ? widget.width
            : (widget.width / 100 * 20) + widget.width,
        height: _isBouncing ? 40 : 48,
        decoration: BoxDecoration(
          color: AppColour.buttonColor,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Align(
          alignment: Alignment.center,
          child: Text(
            widget.label,
            style: TextStyle(
                fontSize: 16.5.sp,
                fontWeight: FontWeight.w400,
                color: AppColour.whiteTextColor),
            textAlign: TextAlign.center,
          ),
        ),
          //style: AppTextStyles.submitButton,
        ),

    );
  }
}


class CustomConvertButton extends StatelessWidget {
  final void Function()? onTap;
  final double? width;
  final Gradient? gradientColour;
  final String label;
  final bool isLoading; // <-- New parameter

  const CustomConvertButton({
    super.key,
    this.onTap,
    this.width,
    this.gradientColour,
    required this.label,
    this.isLoading = false, // <-- Default to false
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap, // disable tap when loading
      child: Container(
        height: 5.5.h,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25.sp),
          gradient: gradientColour,
          color: gradientColour == null ? AppColour.buttonColor : null,
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
            height: 20.sp,
            width: 20.sp,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(AppColour.whiteTextColor),
            ),
          )
              : Text(
            label,
            style: TextStyle(
              fontSize: 16.5.sp,
              fontWeight: FontWeight.w400,
              color: AppColour.whiteTextColor,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}


class NewCustomButton extends StatelessWidget {
  final void Function()? onTap;
  final double? height;
  final double? width;
  final BorderRadiusGeometry? borderRadiusGeometry;
  final Gradient? gradientColour;
  final Color? color;
  final String lable;
  final Color lableColour;
  final FontWeight? fontWeight;
  final BoxBorder? border;
  final double? fontSize;

  const NewCustomButton(
      {super.key,
        this.onTap,
        this.height,
        this.width,
        this.borderRadiusGeometry,
        this.gradientColour,
        this.color,
        required this.lable,
        required this.lableColour,
        this.fontWeight,
        this.fontSize,
        this.border});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
            border: border,
            borderRadius: borderRadiusGeometry,
            gradient: gradientColour,
            color: color),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            lable,
            style: TextStyle(
                fontSize: fontSize, fontWeight: fontWeight, color: lableColour),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}



