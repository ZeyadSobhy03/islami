import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static Future<void> saveOnBoardingState() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setBool('onBoardingCompleted', true);
  }

  static Future<bool> isOnBoardingCompleted() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getBool('onBoardingCompleted') ?? false;
  }
}
