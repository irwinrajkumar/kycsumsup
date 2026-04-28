// ignore_for_file: file_names

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Colors/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class CustomText extends StatelessWidget {
  final String label;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? align;

  const CustomText(
      {super.key,
      required this.label,
      this.fontSize,
      this.fontWeight,
      this.align});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontFamily: "Manrope",
          fontSize: fontSize, color: AppColour.whiteTextColor, fontWeight: fontWeight),
      overflow: TextOverflow.ellipsis,
      textAlign: align,
    );
  }
}

class CustomLogoutText extends StatelessWidget {
  final String label;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? align;

  const CustomLogoutText(
      {super.key,
        required this.label,
        this.fontSize,
        this.fontWeight,
        this.align});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
          fontFamily: "Manrope",
          fontSize: fontSize, color: AppColour.redTextColor, fontWeight: fontWeight),
      textAlign: align,
    );
  }
}

class CustomNormalText extends StatelessWidget {
  final String label;
  final double? fontSize;
  final Color? textColour;
  final FontWeight? fontWeight;
  final TextAlign? align;

  const CustomNormalText(
      {super.key,
        required this.label,
        this.fontSize,
        this.fontWeight,
        this.textColour,
        this.align});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
          fontFamily: "Manrope",
          fontSize: fontSize, color: textColour, fontWeight: fontWeight),
      textAlign: align,
    );
  }
}

class CustomLinkText extends StatelessWidget {
  final String? label;
  final String? labelTwo;
  final String? labelThree;
  final String? labelFour;
  final double? fontSize;
  final double? fontSizeTwo;
  final Color? textColour;
  final Color? textColorOne;
  final FontWeight? fontWeight;
  final FontWeight? fontWeightOne;
  final TextAlign? align;
  final GestureRecognizer onTap;
  final TextDecoration? textDecoration;

  const CustomLinkText(
      {super.key,
        this.label,
        this.labelTwo,
        this.labelThree,
        this.labelFour,
        this.fontSize,
        this.fontSizeTwo,
        this.textColour,
        this.textColorOne,
        this.fontWeight,
        this.fontWeightOne,
        this.align,
        this.textDecoration,
        required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Text.rich(TextSpan(
        text: label,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeightOne,
          color: textColorOne,
        ),
        children: <InlineSpan>[
          TextSpan(
            recognizer: onTap,
            text: labelTwo,
            style: TextStyle(
                fontSize: fontSizeTwo,
                decoration: textDecoration,
                color: textColour,
                fontWeight: fontWeight),
          ),
          TextSpan(
            recognizer: onTap,
            text: labelFour,
            style: TextStyle(
                fontSize: fontSize,
                decoration: textDecoration,
                color: textColorOne,
                fontWeight: fontWeight),
          ),
          TextSpan(
            recognizer: onTap,
            text: labelThree,
            style: TextStyle(
                fontSize: fontSize,
                decoration: textDecoration,
                color: textColour,
                fontWeight: fontWeight),
          )

        ]));
  }
}

class NewCustomText extends StatelessWidget {
  final String lable;
  final double? fontSize;
  final Color? fontColour;
  final FontWeight? fontWeight;
  final TextAlign? align;

  const NewCustomText(
      {super.key,
        required this.lable,
        this.fontSize,
        this.fontColour,
        this.fontWeight,
        this.align});

  @override
  Widget build(BuildContext context) {
    return Text(
      lable,
      style: TextStyle(
          fontSize: fontSize, color: fontColour, fontWeight: fontWeight),
      textAlign: align,
    );
  }
}

class NewCustomLinkText extends StatelessWidget {
  final String lable;
  final String lableTwo;
  final double? fontSize;
  final Color? fontColour;
  final FontWeight? fontWeight;
  final TextAlign? align;
  final GestureRecognizer onTap;

  const NewCustomLinkText(
      {super.key,
        required this.lable,
        required this.lableTwo,
        this.fontSize,
        this.fontColour,
        this.fontWeight,
        this.align,
        required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Text.rich(TextSpan(
        text: lable,
        style: TextStyle(
          fontSize: 16.sp,
          color: Colors.black,
        ),
        children: <InlineSpan>[
          TextSpan(
            recognizer: onTap ,
            text: lableTwo,
            style: TextStyle(
                fontSize: fontSize,
                decoration: TextDecoration.underline,
                color: fontColour,
                fontWeight: fontWeight),
          )
        ]));
  }
}
