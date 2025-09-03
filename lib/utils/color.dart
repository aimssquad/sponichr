import 'package:flutter/material.dart';
//swc colors

const Color primaryColor1= Color(0xFFF162168);
const Color primaryColor2= Color(0xFFF37FEFF);
Color primaryColor2Withopacity10= Color(0xFFF37FEFF).withOpacity(.5);
const Color homeScreenBgColor= Color(0xFFFD6F1F6);
const Color primaryGreen= Color(0xFFF296E01);
const Color primaryLightGreen= Color(0xFFF1EC90B);
const Color primaryPurple= Color(0xFFFD139F2);
const Color primaryOrange= Color(0xFFFfb7500);

// leave module colors
const Color leavePurple=Color(0xFFFD100FF);
const Color leavePurpleLight=Color(0xFFFF5DBFB);
const Color leaveGreen=Color(0xFFF42B300);
const Color leaveGreenLight=Color(0xFFFE7FFE4);
const Color leaveOrange=Color(0xFFFFE5D58);
const Color leaveOrangeLight=Color(0xFFFFFDFDE);
const Color leaveYellow=Color(0xFFFFFA200);
const Color leaveYellowLight=Color(0xFFFFFF1D9);
const Color leaveBlue=Color(0xFFF02BAF6);
const Color leaveBlueLight=Color(0xFFF02BAF6);

final List<Color> progressIndicatorColor = [Colors.blue, Colors.green, Colors.orange, Colors.red];




// old predefine
const AccentColor = Color(0xFFF16823);
const TextFillColor = Colors.grey;
const ActiveTextSliderColor = Colors.white;
const InactiveTextSliderColor = Colors.black;
const ActiveCardColor = Color(0xFFF16823);
const InactiveCardColor = Colors.white;
const InactiveBottomNavigationActiveColor = Colors.grey;
const ActiveBottomNavigationActiveColor = Color(0xFFF16823);
const kDefaultColour = Color.fromARGB(255, 116, 238, 21);
const kAppBarTitleTextStyle =
TextStyle(color: kDefaultColour, fontWeight: FontWeight.bold, fontSize: 18);
const kQRButtonTextStyle =
TextStyle(color: kDefaultColour, fontWeight: FontWeight.bold, fontSize: 17);
const kQRGeneratorButtonTextStyle =
TextStyle(color: kDefaultColour, fontWeight: FontWeight.bold, fontSize: 25);
const primaryText = TextStyle(color: AccentColor, fontSize: 16);
ButtonStyle themeElevatedButtonStyleFrom = ElevatedButton.styleFrom(
  textStyle:
  TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.bold), backgroundColor: AccentColor,
  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22.0)),
);

Widget loading(context) {
  return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Center(child: CircularProgressIndicator()));
}