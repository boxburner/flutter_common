# kreatic_common

Widgets, utilitaires et services partagés entre les projets Kreatic.

## Prérequis

- Dart SDK `^3.9.0`
- Flutter `>=3.35.0`

Pour développer le package (génération de code), il faut Dart ≥3.12 à cause de `injectable_generator`.

## Installation

Le package n'est pas publié sur pub.dev ; on l'ajoute via Git :

```yaml
dependencies:
  kreatic_common:
    git:
      url: https://github.com/boxburner/flutter_common.git
      ref: master
```

## Contenu

| Élément | Rôle |
| --- | --- |
| `KrCommon` | Formats de date (`dd.MM.yyyy`, `HH:mm`…), dates sentinelles (`never`, `infinityDate`), `startOfDay`, `endOfDay`, `tomorrow`, `truncate` |
| `NullableDateFormat` | Extension `DateFormat.formatNullable(DateTime?)` avec texte de remplacement |
| `KrDatePicker` | `FormField<DateTime>` avec sélection de date et, en option, d'heure |
| `KreaticTextValidator` | Validateurs de formulaire : texte, chiffres, nombre, téléphone, email |
| `IAgeCalculatorService` | Calcul d'âge à partir d'une date, injecté via `get_it` / `injectable` |
| `NullableDateCallback` | `typedef void Function(DateTime?)` |

## Utilisation

Initialiser l'injection de dépendances une fois au démarrage, puis récupérer les services :

```dart
import 'package:kreatic_common/kreatic_common.dart';

void main() {
  KreaticCommon(); // enregistre les services dans krCommonGetIt
  final age = krCommonGetIt<IAgeCalculatorService>()
      .getAgeFromDateTime(DateTime(1990, 5, 12));

  KrCommon.formaterForDay.formatNullable(null, replacementIfNull: '-');
}
```

```dart
KrDatePicker(
  hint: 'Date de naissance',
  firstDate: DateTime(1900),
  lastDate: DateTime.now(),
  validator: (d) => d == null ? 'Champ requis' : null,
  onTap: (date) => print(date),
)
```

## Développement

Après modification d'un service annoté `@injectable`, régénérer `kreatic_common.config.dart` :

```sh
dart run build_runner build --delete-conflicting-outputs
```

> `build_runner` reste en 2.16.x : la 2.17 requiert `build` 5, incompatible avec `injectable_generator` 3.x.
