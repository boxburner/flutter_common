import 'package:injectable/injectable.dart';
import 'package:kreatic_common/src/core/services/interface/i_age_calculator_service.dart';

/// Implémentation par défaut, inscrite par `KreaticCommonPackageModule`.
@Injectable(as: IAgeCalculatorService)
class AgeCalculatorService implements IAgeCalculatorService {
  const AgeCalculatorService();

  @override
  int getAgeFromDateTime(DateTime birthDate, {DateTime? now}) {
    final today = now ?? DateTime.now();
    final age = today.year - birthDate.year;
    final birthdayPassed = today.month > birthDate.month ||
        (today.month == birthDate.month && today.day >= birthDate.day);
    return birthdayPassed ? age : age - 1;
  }
}
