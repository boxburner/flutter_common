# Changelog

## 0.1.0

**Changements incompatibles**

- Suppression de l'injection de dépendances : `KreaticCommon`, `krCommonGetIt`, `configureDependencies` et `IAgeCalculatorService` sont retirés. Utiliser `AgeCalculatorService` directement, ou l'inscrire dans le conteneur de l'application. Le package ne dépend plus de `get_it` ni d'`injectable`.
- `KrDatePicker` : suppression des paramètres `expandWithFlex` et `expandedFlex`, qui n'avaient aucun effet.
- SDK minimum : Dart 3.9 / Flutter 3.35, requis par `intl` 0.20.3.

**Corrections**

- `AgeCalculatorService.getAgeFromDateTime` retourne `int` (au lieu de `dynamic`) et accepte un paramètre `now`.
- `KrDatePicker` affiche la valeur sélectionnée, et non plus seulement `initialValue`.
- `KrDatePicker` : annuler le sélecteur conserve la date en place au lieu de l'effacer, et `onTap` n'est plus appelé à l'annulation.
- `KreaticTextValidator.min3LettersValidation` vérifie la longueur minimale de 3 caractères.
- `KreaticTextValidator.validatePhone` accepte les formats `+41 79 123 45 67`, `0041…` et `079…`.

## 0.0.1

- Version initiale : `KrCommon`, `NullableDateFormat`, `KrDatePicker`, `KreaticTextValidator`, `IAgeCalculatorService`.
