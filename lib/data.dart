import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DataManager {
  static final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

  static Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    if (themeNotifier.value == ThemeMode.light) {
      themeNotifier.value = ThemeMode.dark;
      await prefs.setBool('isDark', true);
    } else {
      themeNotifier.value = ThemeMode.light;
      await prefs.setBool('isDark', false);
    }
  }

  static Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('isDark') ?? false;
    themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  static List<Map<String, dynamic>> tasks = [];

  static Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(tasks);
    await prefs.setString('tasks_data', encodedData);
  }

  static Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString('tasks_data');

    if (encodedData != null) {
      final List<dynamic> decoded = jsonDecode(encodedData);
      tasks = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    } else {
      tasks = [
        {"title": "Mobile App", "date": "30 Dec", "desc": "Finish Flutter", "isDone": false},
        {"title": "Math", "date": "28 Dec", "desc": "Linear algebra", "isDone": true},
      ];
    }
  }

  static Future<void> saveHabit(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  static Future<bool> loadHabit(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? false;
  }
}