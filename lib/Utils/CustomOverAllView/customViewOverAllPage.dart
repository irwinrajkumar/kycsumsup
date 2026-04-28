// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:kycsumsup/Utils/Colors%20Images/Colors/colors.dart';
import 'package:kycsumsup/Utils/Custom%20Widgets/Custom%20Loader/custom%20loader.dart';
import 'package:kycsumsup/Utils/Custom%20Widgets/Custom%20Text/custom_Text.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'customoverallview_controller.dart';

class CustomOverAllView extends StatefulWidget {
  final CustomOverAllViewController controller;
  final Widget? child;
  final String appBarName;
  final Widget? bottomNavigationBar;
  final String? name;
  final bool showThemeButton;
  final bool showBackButton;
  final bool loader;
  final double? fontSize;
  final void Function()? backOnTap;

  const CustomOverAllView(
      {super.key,
      this.name,
      this.backOnTap,
      this.fontSize,
      required this.showThemeButton,
      required this.showBackButton,
      required this.controller,
      this.child,
      required this.appBarName,
      this.bottomNavigationBar,
      required this.loader});

  @override
  State<CustomOverAllView> createState() => _CustomOverAllViewState();
}

class _CustomOverAllViewState extends State<CustomOverAllView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: widget.bottomNavigationBar,
          extendBodyBehindAppBar: false,
          appBar: AppBar(
              leading: widget.showBackButton
                  ? GestureDetector(
                  onTap: () {
                    widget.backOnTap ??
                        Navigator.pop(context);
                  },
                  child:  Icon(
                    Icons.arrow_back,
                    color: AppColour.textColor,
                    size: 22.sp,
                  ),
              )
                  : SizedBox(
                width: 10.w,
              ),
              title: Align(
                alignment: Alignment.topCenter,
                child: CustomText(
                  label: widget.appBarName,
                  fontWeight: FontWeight.bold,
                  fontSize: widget.fontSize != null
                      ? widget.fontSize!
                      : 18.sp,
                  align:  TextAlign.center,
                ),
              ),
              actions: [
                SizedBox(
                  width: 30.sp,
                )
              ],
              backgroundColor: Colors.transparent),
          body: Stack(
            children: [
              AbsorbPointer(
                absorbing: widget.controller.isLoading,
                child: Opacity(
                  opacity: widget.controller.isLoading ? 0.9 : 1.0,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(15.sp),
                          child: widget.child,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              CustomLoader(isloading: widget.loader)
            ],
          )),
    );
  }
}
