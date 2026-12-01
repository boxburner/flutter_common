import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:kreatic_common/kreatic_common.dart';

void main() {
  group('KreaticCommonPackageModule', () {
    test("inscrit les services dans le conteneur fourni, pas dans GetIt.instance",
        () async {
      final getIt = GetIt.asNewInstance();
      await KreaticCommonPackageModule().init(GetItHelper(getIt));

      expect(getIt<IAgeCalculatorService>(), isA<AgeCalculatorService>());
      expect(GetIt.instance.isRegistered<IAgeCalculatorService>(), isFalse);
    });
  });

  group('AgeCalculatorService', () {
    const service = AgeCalculatorService();
    final now = DateTime(2026, 6, 15);

    test('anniversaire déjà passé cette année', () {
      expect(service.getAgeFromDateTime(DateTime(1990, 1, 1), now: now), 36);
    });

    test('anniversaire pas encore passé', () {
      expect(service.getAgeFromDateTime(DateTime(1990, 7, 1), now: now), 35);
      expect(service.getAgeFromDateTime(DateTime(1990, 6, 16), now: now), 35);
    });

    test("anniversaire aujourd'hui", () {
      expect(service.getAgeFromDateTime(DateTime(1996, 6, 15), now: now), 30);
    });
  });

  group('KreaticTextValidator', () {
    test('requiredValidation refuse seulement le vide', () {
      expect(KreaticTextValidator.requiredValidation(null), isNotNull);
      expect(KreaticTextValidator.requiredValidation(''), isNotNull);
      expect(KreaticTextValidator.requiredValidation('   '), isNotNull);
      expect(KreaticTextValidator.requiredValidation('Li'), isNull);
      expect(KreaticTextValidator.requiredValidation('A'), isNull);
    });

    test('min3LettersValidation exige 3 caractères', () {
      expect(KreaticTextValidator.min3LettersValidation('ab'), isNotNull);
      expect(KreaticTextValidator.min3LettersValidation('   '), isNotNull);
      expect(KreaticTextValidator.min3LettersValidation('abc'), isNull);
    });

    test('validatePhone accepte les formats suisses et internationaux', () {
      for (final phone in [
        '+41 79 123 45 67',
        '0041791234567',
        '079 123 45 67',
        '+33 6 12 34 56 78',
      ]) {
        expect(KreaticTextValidator.validatePhone(phone), isNull,
            reason: phone);
      }
    });

    test('validatePhone refuse les numéros invalides', () {
      for (final phone in ['', '12345', '79 123 45 67', '+41 abc']) {
        expect(KreaticTextValidator.validatePhone(phone), isNotNull,
            reason: phone);
      }
    });
  });

  group('KrDatePicker', () {
    Future<GlobalKey<FormFieldState<DateTime>>> pump(
        WidgetTester tester, DateTime? initialValue,
        {bool clearable = false, NullableDateCallback? onTap}) async {
      final key = GlobalKey<FormFieldState<DateTime>>();
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: KrDatePicker(
            key: key,
            initialValue: initialValue,
            clearable: clearable,
            onTap: onTap,
            firstDate: DateTime(2000),
            lastDate: DateTime(2030),
          ),
        ),
      ));
      return key;
    }

    testWidgets('affiche la valeur courante du champ', (tester) async {
      final key = await pump(tester, null);
      key.currentState!.didChange(DateTime(2026, 3, 4));
      await tester.pump();
      expect(find.text('04.03.2026'), findsOneWidget);
    });

    testWidgets('annuler le sélecteur conserve la valeur', (tester) async {
      final key = await pump(tester, DateTime(2026, 3, 4));
      await tester.tap(find.byIcon(Icons.calendar_today));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(key.currentState!.value, DateTime(2026, 3, 4));
      expect(find.text('04.03.2026'), findsOneWidget);
    });

    testWidgets("sans clearable, pas de bouton d'effacement", (tester) async {
      await pump(tester, DateTime(2026, 3, 4));
      expect(find.byIcon(Icons.clear), findsNothing);
    });

    testWidgets('clearable : le bouton vide le champ et appelle onTap(null)',
        (tester) async {
      final calls = <DateTime?>[];
      final key = await pump(tester, DateTime(2026, 3, 4),
          clearable: true, onTap: calls.add);
      await tester.tap(find.byIcon(Icons.clear));
      await tester.pump();
      expect(key.currentState!.value, isNull);
      expect(calls, [null]);
      expect(find.byIcon(Icons.clear), findsNothing);
    });

    testWidgets('clearable : pas de bouton tant que le champ est vide',
        (tester) async {
      await pump(tester, null, clearable: true);
      expect(find.byIcon(Icons.clear), findsNothing);
    });
  });
}
