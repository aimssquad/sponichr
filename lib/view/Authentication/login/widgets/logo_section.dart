import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/utils/images.dart';


class LogoSection extends StatelessWidget {
  const LogoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150.h,
      width: 150.h,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 1,
            spreadRadius: .5,
          ),
        ],
      ),
      child: Center(
        child: Image(image: AssetImage(ImageAsset.mainLogo),height: 120.h,),
      ),
    );
  }
}
