import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/main.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/images.dart';


class BackGroundCard extends StatelessWidget {
  const BackGroundCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 450.h,
      width: 405.w,
      child: Image(image: AssetImage(ImageAsset.loginBgFrame)),
    );
  }
}
