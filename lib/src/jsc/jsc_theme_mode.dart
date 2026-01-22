enum JscThemeMode {
  /// Represents the light mode of the theme.
  light('Light'),

  /// Represents the dark mode of the theme.
  dark('Dark'),

  /// Represents the system mode of the theme.
  system('System');

  const JscThemeMode(this.modeName);

  /// A formatted string representing the mode.
  final String modeName;

  /// Whether the mode is light mode.
  bool get isLight => this == JscThemeMode.light;

  /// Whether the mode is dark mode.
  bool get isDark => this == JscThemeMode.dark;

  /// Whether the mode is system mode.
  bool get isSystem => this == JscThemeMode.system;

  /// Loops through the mode values in a cyclic manner and returns the next mode
  /// in the sequence.
  JscThemeMode next() {
    final int nextIndex = (index + 1) % JscThemeMode.values.length;
    return JscThemeMode.values[nextIndex];
  }

  /// Loops through the mode values in a cyclic manner and returns the previous
  /// mode in the sequence.
  JscThemeMode previous() {
    final int previousIndex = (index - 1) % JscThemeMode.values.length;
    return JscThemeMode.values[previousIndex];
  }
}
