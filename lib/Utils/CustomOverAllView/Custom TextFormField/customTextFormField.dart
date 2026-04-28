// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Colors/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class CustomTextFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? suffixText;
  final String? prefixText;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmit;
  final Widget? suffixIcon;
  final Color? fillcolour;
  final bool? filled, obscure;
  final int? length;
  final bool readOnly;
  final FocusNode? node;
  final Color? cursorColor;
  final int? line;
  final TextInputType? keyboardType;
  final AutovalidateMode? autovalidateMode;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? onValidate;
  final BorderRadiusGeometry? borderRadiusGeometry;
  final Widget? prefixIcon;
  final String? lable;
  final Color? lableColour;
  final String? lableTwo;
  final Color? lableTwoColour;
  final String? errorMessage;

  const CustomTextFieldWidget(
      {super.key,
      required this.controller,
      required this.hintText,
      this.suffixText,
      this.onChanged,
      this.onSubmit,
      this.obscure = false,
      this.onValidate,
      this.length,
      this.keyboardType,
      this.inputFormatters,
      this.suffixIcon,
      this.fillcolour,
      this.filled,
      required this.readOnly,
      this.autovalidateMode,
      this.borderRadiusGeometry,
      this.prefixIcon,
      this.node,
      this.line,
      this.cursorColor,
      this.prefixText,
      this.lable,
      this.lableTwo, this.lableColour, this.lableTwoColour,  this.errorMessage});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(TextSpan(
            text: lable,
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColour.whiteTextColor,
            ),
            children: <InlineSpan>[
              TextSpan(
                text: lableTwo,
                style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.red,
                    fontWeight: FontWeight.normal),
              )
            ])),
        SizedBox(
          height: 10.sp,
        ),
        // Container(
        //     decoration: BoxDecoration(
        //       color: AppColour.textFieldColor,
        //       borderRadius: BorderRadius.circular(12.sp),
        //     ),
        //     child:
            TextFormField(
              focusNode: node,
              readOnly: readOnly,
              keyboardType: keyboardType,
              onChanged: onChanged,
              onFieldSubmitted: onSubmit,
              autovalidateMode: autovalidateMode,
              inputFormatters: inputFormatters,
              maxLines: line,
              maxLength: length,
              style: TextStyle(
                color: AppColour.textColor,
                fontSize: 16.sp,
              ),
              cursorColor: cursorColor,
              validator: onValidate,
              obscureText: obscure!,
              controller: controller,
              decoration: InputDecoration(
              errorText: errorMessage,
                counterText: "",
                suffixIcon: suffixIcon,
                suffixText: suffixText,
                suffixStyle: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.grey.shade800,
                    fontWeight: FontWeight.bold),
                prefixIcon: prefixIcon,
                prefixText: prefixText,
                // filled: filled,
                filled: true,
                fillColor: AppColour.textFieldColor,
                hintText: hintText,
                hintStyle: TextStyle(
                    fontSize: 15.sp,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.normal),
                errorStyle: TextStyle(
                    fontSize: 15.sp,
                    color: Colors.redAccent,
                    fontWeight: FontWeight.normal),
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 4.sp,
                    color: AppColour.textFieldBorderColor,
                  ),
                  borderRadius: BorderRadius.circular(12.sp),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 4.sp,
                    color: AppColour.textFieldBorderColor,
                  ),
                  borderRadius: BorderRadius.circular(12.sp),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 4.sp,
                    color: AppColour.textFieldBorderColor,
                  ),
                  borderRadius: BorderRadius.circular(12.sp),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 4.sp,
                    color: Colors.redAccent,
                  ),
                  borderRadius: BorderRadius.circular(12.sp),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 4.sp,
                    color: Colors.redAccent,
                  ),
                  borderRadius: BorderRadius.circular(12.sp),
                ),
                contentPadding: EdgeInsets.only(top: 10.sp, left: 15.sp),
              ),
            )
    // )
    ,
      ],
    );
  }
}
