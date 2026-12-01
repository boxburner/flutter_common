# kreatic_common

Widgets, utilitaires et services partagés entre les projets Kreatic.

## Prérequis

- Dart SDK `^3.9.0`
- Flutter `>=3.35.0`
- `get_it` ^9 et `injectable` ^3 dans l'application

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
| `KreaticTextValidator` | Validateurs de formulaire : champ obligatoire, 3 caractères minimum, chiffres, nombre, téléphone, email |
| `IAgeCalculatorService` / `AgeCalculatorService` | Calcul d'âge à partir d'une date de naissance |
| `KreaticCommonPackageModule` | Module `injectable` qui inscrit les services du package dans le conteneur de l'app |
| `NullableDateCallback` | `typedef void Function(DateTime?)` |

## Utilisation

### Injection de dépendances

Le package n'écrit dans aucun conteneur par lui-même. L'application ajoute son module à sa propre configuration `injectable` :

```dart
@InjectableInit(
  externalPackageModulesBefore: [ExternalModule(KreaticCommonPackageModule)],
)
void configureDependencies() => getIt.init();
```

Les services du package (`IAgeCalculatorService`…) peuvent ensuite être injectés dans les classes `@injectable` de l'app. Sans `injectable` côté app, on peut aussi appeler le module directement :

```dart
await KreaticCommonPackageModule().init(GetItHelper(getIt));
```

### Utilitaires et widgets

```dart
KrCommon.formaterForDay.formatNullable(null, replacementIfNull: '-');
```

```dart
KrDatePicker(
  hint: 'Date de naissance',
  firstDate: DateTime(1900),
  lastDate: DateTime.now(),
  validator: (d) => d == null ? 'Champ requis' : null,
  clearable: true, // bouton pour vider la date, onTap(null)
  onTap: (date) => print(date),
)
```

## Développement

Nécessite Dart ≥3.12 (contrainte d'`injectable_generator`). Après modification d'une classe annotée (`@injectable`, `@singleton`…), régénérer `lib/src/injection.module.dart` :

```sh
dart run build_runner build --delete-conflicting-outputs
```

> `build_runner` reste en 2.16.x : la 2.17 requiert `build` 5, incompatible avec `injectable_generator` 3.x.

## Publier une version

1. Mettre à jour `version` dans `pubspec.yaml` en suivant le [semver](https://semver.org/lang/fr/). Tant qu'on est en `0.x`, un changement incompatible incrémente le chiffre du milieu (`0.1.0` → `0.2.0`).
2. Ajouter une entrée au `CHANGELOG.md`.
3. Après le merge sur `master`, taguer le commit et pousser le tag :

```sh
git tag v0.1.0 && git push origin v0.1.0
```
