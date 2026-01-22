import 'package:flutter/material.dart';
import 'jsc_theme_data.dart';
import 'jsc_theme_manager.dart';
import 'jsc_theme_mode.dart';
import 'stubs.dart';

class JscTheme<T extends Object> extends InheritedWidget {
  final JscThemeMode mode;
  final JscThemeData themeData;
  final JscConfig config;

  /// The current brightness of the theme.
  final Brightness? brightness;

  // Cache resolved configs
  late final ResolvedJscButtonConfig resolvedButtonConfig;
  late final ResolvedJscTextFieldConfig resolvedTextFieldConfig;

  JscTheme({
    super.key,
    required this.themeData,
    required this.config,
    required JscThemeManager<T> manager,
    required super.child,
  })  : mode = manager.mode,
        brightness = manager.brightness {
    resolvedButtonConfig = config.buttonConfig.resolveWithTheme(themeData);
    resolvedTextFieldConfig =
        config.textFieldConfig.resolveWithTheme(themeData);
  }

  static JscTheme of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<JscTheme>();
    assert(theme != null, 'No JscTheme found in context');
    return theme!;
  }

  static JscTheme? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<JscTheme>();
  }

  @override
  bool updateShouldNotify(JscTheme oldWidget) {
    return themeData != oldWidget.themeData ||
        config != oldWidget.config ||
        mode != oldWidget.mode;
  }
}
