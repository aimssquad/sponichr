

import 'package:swc/rest_api/network/network_api_services.dart';
import 'package:swc/utils/logger.dart';

class AttendanceRepository{


  // employee clock in clock out
  static Future<dynamic> employeeClockInClockOut(String url, dynamic data)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getPostApiResponse(url, data);
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");
    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }

  // get employee attendance list
  static Future<dynamic> getEmployeeAttendanceList(String url, dynamic data)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getPostApiResponse(url, data);
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");
    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }

  // get employee attendance status
  static Future<dynamic> getEmployeeAttendanceStatus(String url)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getGetApiResponse(url); 
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");
    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }

  // employee break status
  static Future<dynamic> getEmployeeBreakStatus(String url)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getGetApiResponse(url);
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");
    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }

  // create break
  static Future<dynamic> employeeBreakStartBreakOut(String url, dynamic data)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getPostApiResponse(url, data);
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");
    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }
}