/// A class that provides APIs for sending SMS messages.
class APIServices {
  /// Constructs the SMS API URL with the provided OTP and phone number.
  ///
  /// [otp] The OTP (One-Time Password) to be sent in the message.
  ///
  /// [phoneNumber] The recipient's phone number.
  ///
  /// Returns the constructed API URL for sending the SMS.
  static String smsApi(String phoneNumber,String senderName,double longitude, double latitude) {
    /*// Base URL for sending SMS
    String baseUrl = "http://sms.bulksmsind.in/v2/sendSMS";

    // Username for authentication
    String username = "AjantaFootcare";

    // Message content with OTP
    String message =
        "Your OTP for redemption at Ajanta Footcare, Hatibagan is $otp. This OTP is Valid for 30 minutes";

    // Sender name for the SMS
    String senderName = "AFIPLC";

    // Type of SMS (Transactional)
    String smsType = "TRANS";

    // API key for authentication
    String apiKey = "5099ce86-9f6d-48e9-b395-438dd1490603";

    // PE ID for identification
    String peId = "1601100000000018733";

    // Template ID for message formatting
    String templateId = "1607100000000085778";

    // Constructing the complete API URL with parameters
    String apiUrl =
        "$baseUrl?username=$username&message=$message&sendername=$senderName&smstype=$smsType&numbers=$phoneNumber&apikey=$apiKey&peid=$peId&templateid=$templateId";

    return apiUrl;*/
    String baseEndPoint = "https://103.229.250.200/smpp/sendsms";
    String userName = "ajntaf";
    String passWord = "sms@2024";
    String location = "https://www.google.com/maps/search/?api=1%26query=${longitude.toStringAsFixed(7)},${latitude.toStringAsFixed(7)}";
    String textSms = "Ajanta%20Shoes,%20$senderName%20$phoneNumber%20Need%20your%20assistance,%20at%20$location";
    String apiUrl = "$baseEndPoint?username=$userName&password=$passWord&to=$phoneNumber&from=AJNTAF&text=$textSms";
    return apiUrl;
  }
}
