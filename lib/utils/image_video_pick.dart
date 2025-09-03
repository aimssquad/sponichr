import 'package:image_picker/image_picker.dart';

class ImageVideoPick{

  // get image from camera
  static Future<XFile?> pickImageFromCamera()async{
    final ImagePicker picker = ImagePicker();
    final XFile? image= await picker.pickImage(source: ImageSource.camera);
    return image;
  }

  // get image from gallery
  static Future<XFile?> pickImageFromGallery()async{
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    return image;
  }


}