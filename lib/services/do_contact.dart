import 'package:flutter/material.dart';
import 'package:swc/const%20/strings.dart';
import 'package:swc/utils/utils.dart';
import 'package:url_launcher/url_launcher.dart';

class DoContact{


  whatsappMsg(BuildContext context,String whatsappNumber)async{
    try{
      String url = "whatsapp://send?phone=${whatsappNumber}" +
          "&text=${Uri.encodeComponent('Happy Birthday')}";
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        // If WhatsApp is not installed, show an error message or handle accordingly
        Utils.showGenericToast(whatsappNotInstalled, Colors.red);
      }
    }catch(e){
      print(e.toString());
    }
  }

  phoneCall(){

  }

  email(){

  }
}