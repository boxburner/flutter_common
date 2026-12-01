# kreatic_common

Widgets, utilitaires et services partagés entre les projets Kreatic.

## Prérequis

- Dart SDK `^3.9.0`
- Flutter `>=3.35.0`

## Installation

Le package n'est pas publié sur pub.dev ; on l'ajoute via Git, **toujours sur un tag de version** :

```yaml
dependencies:
  kreatic_common:
    git:
      url: https://github.com/boxburner/flutter_common.git
      ref: v0.1.0
```

Pour monter de version, changer le tag puis lancer `flutter pub upgrade kreatic_common`. Les changements sont listés dans le [CHANGELOG](CHANGELOG.md).

## Contenu

| Élément | Rôle |
| --- | --- |
| `KrCommon` | Formats de date (`dd.MM.yyyy`, `HH:mm`…), dates sentinelles (`never`, `infinityDate`), `startOfDay`, `endOfDay`, `tomorrow`, `truncate` |
| `NullableDateFormat` | Extension `DateFormat.formatNullable(DateTime?)` avec texte de remplacement |
| `KrDatePicker` | `FormField<DateTime>` avec sélection de date et, en option, d'heure |
| `KreaticTextValidator` | Validateurs de formulaire : texte, chiffres, nombre, téléphone, email |
| `AgeCalculatorService` | Calcul d'âge à partir d'une date de naissance |
| `NullableDateCallback` | `typedef void Function(DateTime?)` |

## Utilisation

```dart
import 'package:kreatic_common/kreatic_common.dart';

final age = const AgeCalculatorService().getAgeFromDateTime(DateTime(1990, 5, 12));
KrCommon.formaterForDay.formatNullable(null, replacementIfNull: '-');
```

Le package n'enregistre rien dans un conteneur d'injection. Si l'application utilise `get_it`, elle inscrit elle-même ce dont elle a besoin :

```dart
getIt.registerLazySingleton(() => const AgeCalculatorService());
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

## Publier une version

1. Mettre à jour `version` dans `pubspec.yaml` en suivant le [semver](https://semver.org/lang/fr/). Tant qu'on est en `0.x`, un changement incompatible incrémente le chiffre du milieu (`0.1.0` → `0.2.0`).
2. Ajouter une entrée au `CHANGELOG.md`.
3. Après le merge sur `master`, taguer le commit et pousser le tag :

```sh
git tag v0.1.0 && git push origin v0.1.0
```
