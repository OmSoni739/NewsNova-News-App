import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const String _keyIsSignedUp = 'isSignedUp';

  static Future<void> setSignedUp(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsSignedUp, value);
  }

  static Future<bool> isSignedUp() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsSignedUp) ?? false;
  }
}
