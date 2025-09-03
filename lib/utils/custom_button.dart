import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/main.dart';

class CustomButton extends StatelessWidget {
  final String buttonText;
  final TextStyle buttonTextStyle;
  final Color buttonColor;
  final double? buttonWidth;
  final double buttonHeight;
  final double? borderRadious;
  final VoidCallback onTap;

  const CustomButton({
    Key? key,
    required this.buttonText,
    required this.buttonTextStyle,
    required this.buttonColor,
    this.buttonWidth,
    required this.buttonHeight,
    this.borderRadious,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: MaterialButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadious?? 22.0.r),
        ),
        minWidth: buttonWidth ?? 230.0,
        height: buttonHeight,
        color: buttonColor,
        onPressed: onTap,
        child: Text(
            buttonText,
            style: buttonTextStyle
        ),
      ),
    );
  }
}