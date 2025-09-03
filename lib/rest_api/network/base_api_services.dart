// Base API services class
import 'dart:io';

import 'package:image_picker/image_picker.dart';

abstract class BaseApiServices {
  // Abstract method for making GET requests
   Future<dynamic> getGetApiResponse(String url);

  // Abstract method for making POST requests
   Future<dynamic> getPostApiResponse(String url, dynamic data);

   // Abstract method for making Multipart requests
   Future<dynamic> uploadFile(String url, XFile file, String key, Map<String, String> fieldsData);
}
