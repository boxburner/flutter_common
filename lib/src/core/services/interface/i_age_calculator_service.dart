/// Calcule un âge en années révolues.
abstract interface class IAgeCalculatorService {
  /// Âge à la date [now] (aujourd'hui par défaut) d'une personne née le
  /// [birthDate].
  int getAgeFromDateTime(DateTime birthDate, {DateTime? now});
}
