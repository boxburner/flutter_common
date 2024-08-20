import 'package:flutter_test/flutter_test.dart';
import 'package:kreatic_common/src/core/services/age_calculator_service.dart';

void main() {
group('AgeCalculatorService', () {
    final ageCalculatorService = AgeCalculatorService();

    test('should return correct age for given birth date', () {
      final birthDate = DateTime(1990, 1, 1);
      final age = ageCalculatorService.getAgeFromDateTime(birthDate);
      expect(age, DateTime.now().year - 1990);
    });

    test('should return correct age when birthday has not occurred this year', () {
      final birthDate = DateTime(1990, DateTime.now().month + 1, 1);
      final age = ageCalculatorService.getAgeFromDateTime(birthDate);
      expect(age, DateTime.now().year - 1990 - 1);
    });

    test('should return correct age when birthday is today', () {
      final birthDate = DateTime(DateTime.now().year - 30, DateTime.now().month, DateTime.now().day);
      final age = ageCalculatorService.getAgeFromDateTime(birthDate);
      expect(age, 30);
    });
  });
}
