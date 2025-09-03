
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:swc/services/url_launcher.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/images.dart';
import 'package:swc/utils/widgets/please_wait_custom_loader.dart';

class Utils {
  /// Displays a toast message with the specified [message] and background [backgroundColor].
  /// [message]: The message to be displayed in the toast.
  /// [backgroundColor]: The background color of the toast.
  static void showGenericToast(String message, Color backgroundColor) {
    // Show a toast message using Fluttertoast plugin
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 1,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }


  // app loader with background
 static Widget appLoaderWithBg(context){
    return
      Container(
          height: 100,
          width: 100,
          color: Colors.white,
          child: Center(child: SizedBox(height:100,width:100,child: LoadingAnimationWidget.stretchedDots(color: primaryOrange, size: 80))));
      /*Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryColor1,primaryColor2],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            )
        ),
        child:  const Center(child: CircularProgressIndicator(color: primaryColor1,backgroundColor: primaryColor2,)));*/
  }


  //app loader
  static Widget appLoader(context){
    return Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: Colors.grey.withOpacity(.5),
        child: const Center(child: CircularProgressIndicator(color: primaryColor1,backgroundColor: primaryColor2,)));
  }

  static Widget appLoaderWidget(){
    return  Container(
      height: 100,
        width: 100,
        color: Colors.white,
        child: Center(child: SizedBox(height:100,width:100,child: LoadingAnimationWidget.stretchedDots(color: Colors.red, size: 80))));
  }

  static Widget showIcon(String iconPath, double iconSize, Color iconColor, double containerHeight, double containerWidth){
    return Container(
      height: containerHeight,
      width: containerWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.r),
        color: primaryColor1,
      ),
      child: Center(
        child: Image(image: AssetImage(iconPath),height: iconSize,color: iconColor,),
      ),
    );
  }


  // show icon from network
  static Widget showIconFromNetwork(String iconPath, double iconSize, Color iconColor, double containerHeight, double containerWidth, double containerBorderRadius){
    return Container(
      height: containerHeight,
      width: containerWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(containerBorderRadius?? 4.r),
        color: primaryColor1,
      ),
      child: Center(
        child: Image(image: NetworkImage(iconPath),height: iconSize?? 12.h,width: iconSize?? 20.w,),
      ),
    );
  }


  //Date picker
  static Future<DateTime?> pickDate(BuildContext ctx)async{
    final DateTime? picked = await showDatePicker(
      context: ctx,
      initialDate: DateTime.now(), // Set initial date
      firstDate: DateTime(2000), // Earliest date allowed
      lastDate: DateTime(2100), // Latest date allowed
    );
    if (picked != null) {
      print('picked: $picked');
     return picked;
    }
    return null;
  }
  
  
  // app footer with app logo
  static Widget showFooter(double height, double width, double textSize){
    return Container(
      height: height,
      width: width,
      //color: Colors.red,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Developed & Designed By ',style: TextStyle(fontSize: textSize,color: Colors.black,decoration: TextDecoration.none)),
          GestureDetector(
            onTap: (){
              UrlLauncher.luanchUrl(Uri.parse('https://skilledworkerscloud.co.uk/'));
            },
              child: Image(image: AssetImage(ImageAsset.swcLogo),fit: BoxFit.cover,))
        ],
      ),
    );
  }
}