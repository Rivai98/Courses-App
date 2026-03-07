import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static late SharedPreferences _sharedPref;

  static Future init() async {
    _sharedPref = await SharedPreferences.getInstance();
  }

  static Future saveToken(String token) async {
    await _sharedPref.setString('token', token);
  }

  static String? getToken() {
    return _sharedPref.getString('token');
  }

  static void removeToken() {
    _sharedPref.remove('token');
  }
}
