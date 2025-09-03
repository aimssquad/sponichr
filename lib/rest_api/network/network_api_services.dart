import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:swc/const%20/local_storage_keys.dart';
import 'package:swc/services/local_storage.dart';
import 'package:swc/utils/logger.dart';

import '../exceptions/app_exceptions.dart';
import 'base_api_services.dart';

/// Network API services class extending BaseApiServices
class NetworkApiServices extends BaseApiServices {
  /// Overrides the method for making GET requests
  @override
  Future getGetApiResponse(String url) async {
    String? token=await LocalStorage.getStringFromLocal(userToken);
    Map<String, String> header={
      'Authorization': token!=null?'Bearer $token':'',
      'Accept': 'application/json',};
    dynamic responseJson;
    try {
      final response = await http.get(Uri.parse(url),headers: header).timeout(const Duration(seconds: 20));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    CustomLogger.info("get request>> \nurl: $url\nheader:$header\nresponse: $responseJson");
    return responseJson;
  }

  /// Overrides the method for making POST requests
  @override
  Future getPostApiResponse(String url, data) async {
    String? token=await LocalStorage.getStringFromLocal(userToken);
    Map<String, String> header={
      'Authorization': token!=null?'Bearer $token':'',
      'Accept': 'application/json',};
    dynamic responseJson;
    try {
      Response response = await post(Uri.parse(url), body: data,headers: header)
          .timeout(const Duration(seconds: 20));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    CustomLogger.info("post request>> \nurl: $url\nheader:$header\npayload:$data\nresponse: $responseJson");
    return responseJson;
  }

  ///overrides the method for making multipart requests
  @override
  Future uploadFile(String url, XFile? file, String key, Map<String, String> fieldsData) async{
    //print('field keys: $fieldKeys \n field value: $fieldValues\n file: ${file.name} - ${file.path}\n url: $url\n file key: $key');
    String? token=await LocalStorage.getStringFromLocal(userToken);
    print('token: $token');
    dynamic responseJson;
    try{
      var request = await http.MultipartRequest(
        'POST',
        Uri.parse(url),
      );

         if(file !=null){
           request.files.add(
             await http.MultipartFile.fromPath(
               key,  // This should match the API key for the file
               file.path,
               //contentType: mediaType,
             ),
           );
         }



      if(fieldsData.isNotEmpty){
        request.fields.addAll(fieldsData);
      }else{
        print('field data is there');
      }

      request.headers.addAll({
        'Authorization': 'Bearer $token', // If needed
        'Accept': 'application/json',
      });

      var response =await request.send();
      if (response.statusCode == 200) {
        print('Upload successful');
         responseJson = await response.stream.bytesToString();
        print(responseJson);
      } else {
        print('Upload failed with status: ${response.statusCode}');
      }
      //responseJson= returnResponse(response as http.Response);

    }on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return jsonDecode(responseJson);
  }

  /// Handles the response from the HTTP request
  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
        throw UnauthorizedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error occurred while communicating with server' +
                'with status code ${response.statusCode.toString()}');
    }
  }
}
