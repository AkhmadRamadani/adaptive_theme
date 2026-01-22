import 'package:flutter/material.dart';
import 'jsc_theme_data.dart';
import 'jsc_theme_manager.dart';
import 'jsc_theme_mode.dart';
import 'jsc_theme.dart';
import 'stubs.dart';

class JscMaterialApp extends StatefulWidget {
  final JscThemeData? theme;
  final JscThemeData? darkTheme;
  final JscThemeMode themeMode;
  final JscConfig config;
  final Widget? home;
  final Map<String, WidgetBuilder>? routes;
  final String? initialRoute;
  final RouteFactory? onGenerateRoute;
  final String title;
  final Locale? locale;
  final List<LocalizationsDelegate>? localizationsDelegates;
  final List<Locale>? supportedLocales;
  final bool debugShowFloatingThemeButton;

  const JscMaterialApp({
    super.key,
    this.theme,
    this.darkTheme,
    this.themeMode = JscThemeMode.system,
    this.config = const JscConfig(),
    this.home,
    this.routes,
    this.initialRoute,
    this.onGenerateRoute,
    this.title = '',
    this.locale,
    this.localizationsDelegates,
    this.supportedLocales = const <Locale>[Locale('en', 'US')],
    this.debugShowFloatingThemeButton = false,
  });

  @override
  State<JscMaterialApp> createState() => _JscMaterialAppState();

  static JscThemeManager<JscThemeData> of(BuildContext context) {
    final state = context.findAncestorStateOfType<_JscMaterialAppState>();
    assert(state != null, 'No JscMaterialApp found in context');
    return state!;
  }
}

class _JscMaterialAppState extends State<JscMaterialApp> with WidgetsBindingObserver, JscThemeManager<JscThemeData> {

  bool _debugShowFloatingThemeButton = false;
  late final JscThemeData _defaultLight;
  late final JscThemeData _defaultDark;

  @override
  bool get debugShowFloatingThemeButton => _debugShowFloatingThemeButton;

  @override
  void initState() {
    super.initState();
    _debugShowFloatingThemeButton = widget.debugShowFloatingThemeButton;
    _defaultLight = widget.theme ?? JscThemeData.light();
    _defaultDark = widget.darkTheme ?? JscThemeData.dark();
    initialize(
      light: _defaultLight,
      dark: _defaultDark,
      initial: widget.themeMode,
      overrideMode: null, // Could add this as param if needed
    );
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
    if (mode.isSystem && mounted) setState(() {});
  }

  @override
  void dispose() {
    modeChangeNotifier.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  bool get isDefault =>
      lightTheme == _defaultLight &&
      darkTheme == _defaultDark &&
      mode == defaultMode;

  @override
  Brightness? get brightness => theme.colorScheme is JscLifeDarkColorScheme ? Brightness.dark : Brightness.light;
  // This brightness logic depends on how JscThemeData.colorScheme is defined.
  // Assuming JscThemeData.light() uses JscLifeLightColorScheme and dark() uses JscLifeDarkColorScheme.
  // However, JscThemeManager.theme returns _theme or _darkTheme.

  @override
  void updateState() {
     if (mounted) setState(() {});
  }

  @override
  void setDebugShowFloatingThemeButton(bool enabled) {
    setState(() {
      _debugShowFloatingThemeButton = enabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Resize(
      builder: () {
        return MaterialApp(
          title: widget.title,
          theme: _buildMaterialTheme(lightTheme),
          darkTheme: _buildMaterialTheme(darkTheme),
          themeMode: _mapThemeMode(mode),
          locale: widget.locale,
          localizationsDelegates: widget.localizationsDelegates,
          supportedLocales: widget.supportedLocales!,
          home: widget.home,
          routes: widget.routes ?? {},
          initialRoute: widget.initialRoute,
          onGenerateRoute: widget.onGenerateRoute, // Add this
          builder: (context, child) {
             // We need to ensure JscTheme is around the child if routes are not used or for overlay
             return JscTheme(
               themeData: theme,
               config: widget.config,
               manager: this,
               child: child ?? const SizedBox(),
             );
          },
        );
      },
    );
  }

  ThemeMode _mapThemeMode(JscThemeMode mode) {
    switch (mode) {
      case JscThemeMode.light:
        return ThemeMode.light;
      case JscThemeMode.dark:
        return ThemeMode.dark;
      case JscThemeMode.system:
        return ThemeMode.system;
    }
  }

  ThemeData _buildMaterialTheme(JscThemeData jscTheme) {
    return ThemeData(
      primaryColor: jscTheme.colorScheme.primary,
      scaffoldBackgroundColor: jscTheme.colorScheme.background,
      colorScheme: ColorScheme(
        brightness: jscTheme.colorScheme is JscLifeDarkColorScheme
            ? Brightness.dark
            : Brightness.light,
        primary: jscTheme.colorScheme.primary,
        onPrimary: jscTheme.colorScheme.onPrimary,
        secondary: jscTheme.colorScheme.secondary,
        onSecondary: jscTheme.colorScheme.onSecondary,
        error: jscTheme.colorScheme.error,
        onError: jscTheme.colorScheme.onError,
        surface: jscTheme.colorScheme.surface,
        onSurface: jscTheme.colorScheme.onSurface,
      ),
      textTheme: TextTheme(
        displayLarge: jscTheme.textStyle.display,
        titleLarge: jscTheme.textStyle.title,
        titleMedium: jscTheme.textStyle.subtitle,
        bodyLarge: jscTheme.textStyle.body,
        bodyMedium: jscTheme.textStyle.caption,
        labelSmall: jscTheme.textStyle.overline,
      ),
    );
  }
}
