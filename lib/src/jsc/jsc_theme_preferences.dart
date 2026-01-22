import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'jsc_theme_mode.dart';

/// Utility for storing theme info in SharedPreferences
class JscThemePreferences {
  /// Represents the current theme mode.
  late JscThemeMode mode;

  /// Represents the default theme mode.
  late JscThemeMode defaultMode;

  static const String prefKey = 'jsc_theme_preferences';

  JscThemePreferences._(this.mode, this.defaultMode);

  /// Creates a new instance of JscThemePreferences with the given [mode].
  JscThemePreferences.initial({JscThemeMode mode = JscThemeMode.light})
      : this._(mode, mode);

  /// Resets the saved preferences to the default values.
  void reset() => mode = defaultMode;

  /// Creates a new instance of JscThemePreferences from the given [json] data.
  JscThemePreferences.fromJson(Map<String, dynamic> json) {
    if (json['theme_mode'] != null) {
      mode = JscThemeMode.values[json['theme_mode']];
    } else {
      mode = JscThemeMode.light;
    }
    if (json['default_theme_mode'] != null) {
      defaultMode = JscThemeMode.values[json['default_theme_mode']];
    } else {
      defaultMode = mode;
    }
  }

  /// Converts the current instance to a json object.
  Map<String, dynamic> toJson() =>
      {'theme_mode': mode.index, 'default_theme_mode': defaultMode.index};

  /// saves the current theme preferences to the shared-preferences
  Future<void> save() {
    final SharedPreferencesAsync prefs = SharedPreferencesAsync();
    return prefs.setString(prefKey, json.encode(toJson()));
  }

  /// retrieves preferences from the shared-preferences
  static Future<JscThemePreferences?> fromPrefs() async {
    try {
      final SharedPreferencesAsync prefs = SharedPreferencesAsync();
      final themeDataString = await prefs.getString(prefKey);
      if (themeDataString == null || themeDataString.isEmpty) return null;
      return JscThemePreferences.fromJson(json.decode(themeDataString));
    } on Exception catch (error, stacktrace) {
      if (kDebugMode) {
        print(error);
        print(stacktrace);
      }
      return null;
    }
  }
}
