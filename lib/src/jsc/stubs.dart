import 'package:flutter/material.dart';
import 'jsc_theme_data.dart';

class JscColorScheme {
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color error;
  final Color onError;
  final Color background;
  final Color surface;
  final Color onSurface;

  const JscColorScheme({
    this.primary = Colors.blue,
    this.onPrimary = Colors.white,
    this.secondary = Colors.green,
    this.onSecondary = Colors.white,
    this.error = Colors.red,
    this.onError = Colors.white,
    this.background = Colors.white,
    this.surface = Colors.white,
    this.onSurface = Colors.black,
  });
}
class JscLifeLightColorScheme extends JscColorScheme {}
class JscLifeDarkColorScheme extends JscColorScheme {}

class JscAnimation {}
class JscRegularAnimation extends JscAnimation {}

class JscBarrierConfig {}
class JscRegularBarrierConfig extends JscBarrierConfig {}
class JscLifeBarrierConfig extends JscBarrierConfig {}

class JscRadius {}
class JscRegularRadius extends JscRadius {}

class JscShadow {}
class JscRegularShadow extends JscShadow {}

class JscSize {}
class JscRegularSize extends JscSize {}

class JscHaptic {}
class JscRegularHaptic extends JscHaptic {}

class JscTextStyle {
   final TextStyle display;
   final TextStyle title;
   final TextStyle subtitle;
   final TextStyle body;
   final TextStyle caption;
   final TextStyle overline;

   const JscTextStyle({
     this.display = const TextStyle(),
     this.title = const TextStyle(),
     this.subtitle = const TextStyle(),
     this.body = const TextStyle(),
     this.caption = const TextStyle(),
     this.overline = const TextStyle(),
   });
}
class JscRegularTextStyle extends JscTextStyle {
  const JscRegularTextStyle();
}

class JscConfig {
  final JscButtonConfig buttonConfig;
  final JscTextFieldConfig textFieldConfig;
  const JscConfig({
     this.buttonConfig = const JscButtonConfig(),
     this.textFieldConfig = const JscTextFieldConfig(),
  });
}

class JscButtonConfig {
  const JscButtonConfig();
  ResolvedJscButtonConfig resolveWithTheme(JscThemeData theme) => ResolvedJscButtonConfig();
}
class ResolvedJscButtonConfig {}

class JscTextFieldConfig {
  const JscTextFieldConfig();
  ResolvedJscTextFieldConfig resolveWithTheme(JscThemeData theme) => ResolvedJscTextFieldConfig();
}
class ResolvedJscTextFieldConfig {}

class Resize extends StatelessWidget {
  final Widget Function() builder;
  const Resize({super.key, required this.builder});
  @override
  Widget build(BuildContext context) => builder();
}
