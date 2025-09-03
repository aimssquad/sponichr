import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/main.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/images.dart';
import 'package:swc/utils/utils.dart';
import 'package:swc/view/main_page.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  int height=100;
  Timer? timer;

  void heightDecrease(){
    timer= Timer.periodic(const Duration(milliseconds: 30), (timer){
      if(height>10){
        setState(() {
          height-=5;
        });
      }
      else{
        timer.cancel();
        timer =Timer.periodic(const Duration(milliseconds: 50), (timer){
          if(height<=200){
            setState(() {
              height+=5;
            });
          }
          else{
            timer.cancel();
          }
        });
      }
    });
  }

  Future<void> navigateToMainPage()async{
    await Future.delayed(const Duration(seconds: 3)).then((_){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const MainPage()));
    });
  }
  
  @override
  void initState(){
    // TODO: implement initState
    super.initState();
    heightDecrease();
    navigateToMainPage();
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.bottomEnd,
      children: [
        Container(
          decoration: const BoxDecoration(
            /*gradient: LinearGradient(
              colors: [primaryColor1,primaryColor2],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            )*/
            color: Colors.white
          ),
          child: Center(
            child: Image(image: AssetImage(ImageAsset.mainLogo),height: height.h,),
          ),
        ),
        Utils.showFooter(70.h, 200.w, 8.sp)
      ],
    );
  }
}
