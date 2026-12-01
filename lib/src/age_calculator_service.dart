import 'package:injectable/injectable.dart';

/// Calcule un âge en années révolues.
abstract interface class IAgeCalculatorService {
  /// Âge à la date [now] (aujourd'hui par défaut) d'une personne née le
  /// [birthDate].
  int getAgeFromDateTime(DateTime birthDate, {DateTime? now});
}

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
