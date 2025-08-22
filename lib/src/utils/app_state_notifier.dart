import 'package:flutter/material.dart';
import 'package:shared/main.dart';

// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';

bool isDarkMode = true;

class AppStateNotifier extends ChangeNotifier {
  Future<bool> getTheme() async {
    // ignore: unused_local_variable
    final SharedPreferences sharedPreferences = await prefs;
    isDarkMode = sharedPreferences.getBool("isDarkMode") ?? true;
    return isDarkMode;
  }

  void updateTheme(bool isdarkMode) async {
    final SharedPreferences sharedPreferences = await prefs;
    sharedPreferences.setBool("isDarkMode", isdarkMode);
    isDarkMode = isdarkMode;
    notifyListeners();
  }
}
