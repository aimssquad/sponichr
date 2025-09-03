import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/utils/color.dart';
import 'package:swc/utils/images.dart';
import 'package:swc/utils/utils.dart';

class CustomDrawer extends StatelessWidget {
  final List<Widget> drawerContents;
  const CustomDrawer({super.key,
    required this.drawerContents
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: drawerContents
      ),
    );
  }
}
