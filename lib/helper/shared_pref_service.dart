import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {

  static final SharedPrefService _instance = SharedPrefService._internal();

  factory SharedPrefService() {
    return _instance;
  }

  SharedPrefService._internal();

  static SharedPreferences? _prefs;

  static Future init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future setString(String key, String value) async {
    await _prefs!.setString(key, value);
  }

  String? getString(String key) {
    return _prefs!.getString(key);
  }

  Future setBool(String key, bool value) async {
    await _prefs!.setBool(key, value);
  }

  bool getBool(String key) {
    return _prefs!.getBool(key) ?? false;
  }

  Future remove(String key) async {
    await _prefs!.remove(key);
  }

  Future clear() async {
    await _prefs!.clear();
  }
}