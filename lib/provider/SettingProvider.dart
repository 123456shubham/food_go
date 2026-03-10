import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../helper/pref_key.dart';
import '../helper/shared_pref_service.dart';
class SettingProvider extends ChangeNotifier {

  ThemeMode _mode = ThemeMode.light;

  ThemeMode get mode => _mode;

  bool get isDark => _mode == ThemeMode.dark;

  SettingProvider() {
    loadTheme();
  }

  void loadTheme() {

    SharedPrefService prefs = SharedPrefService();

    bool isDark = prefs.getBool(PrefKey.isDark);

    _mode = isDark ? ThemeMode.dark : ThemeMode.light;

    notifyListeners();
  }

  void toggleTheme(bool value) async {

    SharedPrefService prefs = SharedPrefService();

    _mode = value ? ThemeMode.dark : ThemeMode.light;

    await prefs.setBool(PrefKey.isDark, value);

    notifyListeners();
  }

}