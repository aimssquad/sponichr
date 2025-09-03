import 'package:file_picker/file_picker.dart';

class FilePick{



  //pick single file
  static Future<PlatformFile?> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx']
    );

    if (result != null) {
      return result.files.first; // Returning PlatformFile which contains all details
    } else {
      return null; // User canceled the picker
    }
  }
}