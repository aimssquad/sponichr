import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:swc/rest_api/network/network_api_services.dart';
import 'package:swc/utils/logger.dart';

class AuthRepository{

  //user login
  static Future<dynamic> getUserLoginData(String url, dynamic data)async{
    dynamic responseData;
    try{
       responseData= await NetworkApiServices().getPostApiResponse(url, data);
      CustomLogger.info("getUserLoginData>> \nurl: $url\npostData: $data\nresponse: $responseData");

    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }

  // upload profile image
  static Future<dynamic> uploadUserProfileImage(String url, XFile file, String key)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().uploadFile(url, file, key, {});
      CustomLogger.info("upload user profile image>> \nurl: $url\npostData: ${file.path}\nresponse: $responseData");

    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }
}