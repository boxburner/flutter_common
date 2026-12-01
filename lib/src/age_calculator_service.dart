/// Calcule un âge en années révolues.
///
/// Sans état : l'application peut l'instancier directement
/// (`const AgeCalculatorService()`) ou l'inscrire dans son propre conteneur
/// d'injection. Pour un mock, `implements AgeCalculatorService`.
class AgeCalculatorService {
  const AgeCalculatorService();

  /// Âge à la date [now] (aujourd'hui par défaut) d'une personne née le
  /// [birthDate].
  int getAgeFromDateTime(DateTime birthDate, {DateTime? now}) {
    final today = now ?? DateTime.now();
    final age = today.year - birthDate.year;
    final birthdayPassed = today.month > birthDate.month ||
        (today.month == birthDate.month && today.day >= birthDate.day);
    return birthdayPassed ? age : age - 1;
  }
}
