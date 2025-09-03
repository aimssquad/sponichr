import 'package:swc/utils/logger.dart';

import '../../rest_api/network/network_api_services.dart';

class HomeRepository{

  //user home menu
  static Future<dynamic> getUserHomeMenuData(String url)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getGetApiResponse(url);
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");

    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }

  // employee birthday data fetch
  static Future<dynamic> getEmployeeBirthdayData(String url)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getGetApiResponse(url);
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");

    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }
}