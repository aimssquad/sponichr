import 'package:cross_file/src/types/interface.dart';
import 'package:file_picker/file_picker.dart';
import 'package:swc/rest_api/network/network_api_services.dart';
import 'package:swc/utils/logger.dart';

class LeaveRepository{


  // get leave list data
  static Future<dynamic> getLeaveListData(String url, Map<String, dynamic> data)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getPostApiResponse(url,data);
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");

    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }
  
  
  // get leave type data
  static Future<dynamic> getLeaveTypeData(String url)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getGetApiResponse(url);
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");

    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }


  //get leave in hand
  static Future<dynamic> getLeaveInHand(String url, Map<String, dynamic> data)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getPostApiResponse(url, data);
      //CustomLogger.info("home menu Data>> \nurl: $url\nresponse: $responseData");

    }catch(e){
      CustomLogger.error(e);
    }
    return responseData;
  }

  // get employee list for send mail
  static Future<dynamic> getEmployeeEmailList(String url)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getGetApiResponse(url);
    }catch(e){
      print(e.toString());
    }
    return responseData;
  }


  // leave apply
  static Future<dynamic> leaveApply( String url, PlatformFile? file, List<String> fieldValue)async{
    print('filed values: $fieldValue');
    dynamic responseData;
    Map<String, String> fields={
      'leave_type': fieldValue[0],
      'from_date': fieldValue[1],
      'to_date':fieldValue[2],
      'leave_inhand':'',
      'leave_cos':fieldValue[4],
      'notify_email':fieldValue[5]
    };
    //List<String> fieldKeys=['leave_type', 'from_date', 'to_date', 'leave_inhand', 'leave_cos', 'notify_emp_id'];
    //print('field keys: $fieldKeys \n field value: $fieldValue');

    try{
      if(file==null){
        print('file null');
        responseData=await NetworkApiServices().getPostApiResponse(url, fields);
      }else{
        print('file not null');
        responseData = await NetworkApiServices().uploadFile(url, file.xFile, 'doc_image',fields );
      }
    }catch(e){
      print(e.toString());
    }
    return responseData;
  }

  // get employee leave balance
  static Future<dynamic> getEmployeeLeaveBalance(String url)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getGetApiResponse(url);
    }catch(e){
      print(e.toString());
    }
    return responseData;
  }

  // get employee holiday list
  static Future<dynamic> getEmployeeHolidayList(String url)async{
    dynamic responseData;
    try{
      responseData= await NetworkApiServices().getGetApiResponse(url);
    }catch(e){
      print(e.toString());
    }
    return responseData;
  }
}