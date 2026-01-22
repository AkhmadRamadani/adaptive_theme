import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Relative imports to the created files
import '../lib/src/jsc/jsc_material_app.dart';
import '../lib/src/jsc/jsc_theme_mode.dart';
import '../lib/src/jsc/jsc_theme_data.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('JscMaterialApp loads with default theme', (WidgetTester tester) async {
    await tester.pumpWidget(const JscMaterialApp(
      themeMode: JscThemeMode.light,
      home: Scaffold(body: Text('Hello')),
    ));

    await tester.pumpAndSettle();

    expect(find.text('Hello'), findsOneWidget);

    final context = tester.element(find.byType(JscMaterialApp));
    final manager = JscMaterialApp.of(context);

    expect(manager.mode, JscThemeMode.light);
  });

  testWidgets('JscMaterialApp switches theme', (WidgetTester tester) async {
    await tester.pumpWidget(const JscMaterialApp(
      themeMode: JscThemeMode.light,
      home: Scaffold(body: Text('Hello')),
    ));

    await tester.pumpAndSettle();

    final context = tester.element(find.byType(JscMaterialApp));
    final manager = JscMaterialApp.of(context);

    expect(manager.mode, JscThemeMode.light);

    manager.setDark();
    await tester.pumpAndSettle();

    expect(manager.mode, JscThemeMode.dark);
  });
}
