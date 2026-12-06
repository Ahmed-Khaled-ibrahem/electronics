import 'package:electronics/app.dart';
import 'package:electronics/core/storage/preferences_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> pumpApp(WidgetTester tester, Map<String, Object> prefs) async {
    SharedPreferences.setMockInitialValues(prefs);
    final instance = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(instance)],
        child: const ElectronicsApp(),
      ),
    );
  }

  testWidgets('home loads categories after skeleton', (tester) async {
    await pumpApp(tester, {'language_code': 'en'});
    await tester.pump();
    expect(find.text('What are we building today?'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Calculators'), findsWidgets);
  });

  testWidgets('saved Arabic locale renders Arabic strings', (tester) async {
    await pumpApp(tester, {'language_code': 'ar'});
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('الرئيسية'), findsOneWidget);
  });
}
