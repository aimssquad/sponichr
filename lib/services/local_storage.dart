import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {


  //existing user get
  static Future<bool> getExistingUser()async{
    final instance = await SharedPreferences.getInstance();
    return instance.getBool('existingUser') ?? false;
  }

  //existing user set
  static Future<void> setExistingUser()async{
    final instance = await SharedPreferences.getInstance();
    await instance.setBool('existingUser', true);
  }

  //clear local storage data
  static Future<void> clearLocalStorageData()async{
    final instance =await SharedPreferences.getInstance();
    await instance.clear();
  }

  // set string data
  static Future<void> setStringToLocal(String key, String value)async{
    final instance =await SharedPreferences.getInstance();
    await instance.setString(key, value);
  }

  // get string from local
  static Future<String?> getStringFromLocal(String key)async{
    final instance =await SharedPreferences.getInstance();
    return instance.getString(key);
  }
















  static Future<bool> hasAcceptedLocationTerms() async{

    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();

    // Check if the user has accepted the location terms
    return instance.getBool('hasAcceptedLocationTerms') ?? false;

  }

  static Future<void> setAcceptedLocationTerms(bool value) async{

    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();

    // Set the value of the location terms
    await instance.setBool('hasAcceptedLocationTerms', value);

  }

  //set torchlight setting option on/off
  static Future<void> setTorchLightSettingEnableDisable(bool value)async{
    final instance = await SharedPreferences.getInstance();
    await instance.setBool('torchSettingEnableDisable', value);
  }

  //get torchlight setting enable disable value on/off
  static Future<bool?> getTorchLightSettingEnableDisable()async{
    final instance = await SharedPreferences.getInstance();
    return await instance.getBool('torchSettingEnableDisable');
  }

  // set torchlight setting
  static Future<void> setTorchLightSetting(String torchSetting)async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    await instance.setString('torchSetting', torchSetting);
  }

  //get torchlight setting
  static Future<String?> getTorchLightSetting()async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    return await instance.getString('torchSetting');
  }

  //set daily stepcount
  static Future<void> setDailyStepCount(int stepCount)async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    await instance.setInt('stepCount', stepCount);
  }

  //get daily stepcount
  static Future<int?> getDailyStepCount()async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    return await instance.getInt('stepCount');
  }

  //set daily distance
  static Future<void> setDailyDistance(double distance)async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    await instance.setDouble('distance', distance);
  }

  //get daily distance
  static Future<double?> getDailyDistance()async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    return await instance.getDouble('distance');
  }

  //set daily calorie
  static Future<void> setDailyCalorie(double calorie)async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    await instance.setDouble('calorie', calorie);
  }

  //get daily calorie
  static Future<double?> getDailyCalorie()async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    return await instance.getDouble('calorie');
  }


  //set last recorded at
  static Future<void> setLastRecordedAt(String dateTime)async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    await instance.setString('lastRecordedAt', dateTime);
  }

  //get last recorded at
  static Future<String?> getLastRecordedAt()async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    return await instance.getString('lastRecordedAt');
  }


  //set shoe stepcount value
  static Future<void> setShoeStepCountValue(int shoeStepCountValue)async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    await instance.setInt('shoeStepCountValue', shoeStepCountValue);
  }

  //get shoe stepcount value
  static Future<int?> getShoeStepCountValue()async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    return await instance.getInt('shoeStepCountValue');
  }


  //set remember me credential
  static Future<void> setMyCredential(String cred)async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    await instance.setString('myCredential', cred);
  }

  //get shoe stepcount value
  static Future<String?> getMyCredential()async{
    // Initialize the SharedPreferences
    final instance = await SharedPreferences.getInstance();
    return await instance.getString('myCredential');
  }




}