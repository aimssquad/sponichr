import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/images.dart';


class HomeSearchbar extends StatelessWidget {
  const HomeSearchbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 69.h,
      width: 392.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SizedBox(
              height: 69.h,
                width: 250.w,
                child: Center(
                  child: TextFormField(
                    decoration: InputDecoration(
                      border: InputBorder.none, // Removes border
                      enabledBorder: InputBorder.none, // Removes border when not focused
                      focusedBorder: InputBorder.none, // Removes border when focused
                      errorBorder: InputBorder.none, // Removes border when there is an error
                      disabledBorder: InputBorder.none, // Removes border when disabled
                      hintText: 'Search Activities...',
                      hintStyle: TextStyle(color: Colors.grey,fontSize:14.sp)
                    ),
                  ),
                )
            ),
          ),
          Container(
            height: 69.h,
            width: 69.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(topRight: Radius.circular(12.r),bottomRight: Radius.circular(12.r)),
              color: primaryColor1
            ),
            child: Center(
              child: Image(image: AssetImage(ImageAsset.searchIcon,),color: Colors.white,height: 20,width: 20,),
            ),
          )
        ],
      ),
    );
  }
}
