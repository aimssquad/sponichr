import 'package:url_launcher/url_launcher.dart';

class UrlLauncher{



  // launch url
  static Future<void> luanchUrl(Uri url)async{
    if (!await launchUrl(
    url,
    mode: LaunchMode.externalApplication,
    )) {
    throw Exception('Could not launch $url');
    }
  }
}