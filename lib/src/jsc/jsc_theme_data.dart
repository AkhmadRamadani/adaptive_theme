import 'stubs.dart';

class JscThemeData {
  final JscColorScheme colorScheme;
  final JscAnimation animation;
  final JscBarrierConfig barrierConfig;
  final JscRadius radius;
  final JscShadow shadow;
  final JscSize size;
  final JscHaptic haptic;
  final JscTextStyle textStyle;

  JscThemeData({
    required this.colorScheme,
    JscAnimation? animation,
    JscBarrierConfig? barrierConfig,
    JscRadius? radius,
    JscShadow? shadow,
    JscSize? size,
    JscHaptic? haptic,
    JscTextStyle? textStyle,
  })  : animation = animation ?? JscRegularAnimation(),
        barrierConfig = barrierConfig ?? JscRegularBarrierConfig(),
        radius = radius ?? JscRegularRadius(),
        shadow = shadow ?? JscRegularShadow(),
        size = size ?? JscRegularSize(),
        haptic = haptic ?? JscRegularHaptic(),
        textStyle = textStyle ?? const JscRegularTextStyle();

  // Light theme factory
  factory JscThemeData.light() {
    return JscThemeData(
      colorScheme: JscLifeLightColorScheme(),
    );
  }

  // Dark theme factory
  factory JscThemeData.dark() {
    return JscThemeData(
      colorScheme: JscLifeDarkColorScheme(),
    );
  }

  // Life-specific light theme
  factory JscThemeData.lifeLight() {
    return JscThemeData(
      colorScheme: JscLifeLightColorScheme(),
      barrierConfig: JscLifeBarrierConfig(),
    );
  }

  // Copy with method for theme modifications
  JscThemeData copyWith({
    JscColorScheme? colorScheme,
    JscAnimation? animation,
    JscBarrierConfig? barrierConfig,
    JscRadius? radius,
    JscShadow? shadow,
    JscSize? size,
    JscHaptic? haptic,
  }) {
    return JscThemeData(
      colorScheme: colorScheme ?? this.colorScheme,
      animation: animation ?? this.animation,
      barrierConfig: barrierConfig ?? this.barrierConfig,
      radius: radius ?? this.radius,
      shadow: shadow ?? this.shadow,
      size: size ?? this.size,
      haptic: haptic ?? this.haptic,
    );
  }
}
