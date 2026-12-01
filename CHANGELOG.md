# Changelog

## 0.1.1

- `KreaticTextValidator.requiredValidation` : champ obligatoire sans contrainte de longueur, pour les noms et prénoms courts que `min3LettersValidation` refuse depuis 0.1.0.
- `KrDatePicker` : paramètre `clearable` (faux par défaut) qui affiche un bouton pour vider la date et appelle `onTap(null)`. Depuis 0.1.0, annuler le sélecteur ne vide plus le champ ; ce bouton redonne un moyen explicite de le faire.

## 0.1.0

**Changements incompatibles**

- Le package est désormais un *micro-package* `injectable` : il n'inscrit plus ses services dans `GetIt.instance`. `KreaticCommon`, `krCommonGetIt` et `configureDependencies` sont retirés ; l'application ajoute `ExternalModule(KreaticCommonPackageModule)` à son `@InjectableInit` (voir README).
- `KrDatePicker` : suppression des paramètres `expandWithFlex` et `expandedFlex`, qui n'avaient aucun effet.
- SDK minimum : Dart 3.9 / Flutter 3.35, requis par `intl` 0.20.3.

**Corrections**

- `AgeCalculatorService.getAgeFromDateTime` retourne `int` (au lieu de `dynamic`) et accepte un paramètre `now`.
- `AgeCalculatorService` est exporté, et peut être utilisé sans injection.
- `KrDatePicker` affiche la valeur sélectionnée, et non plus seulement `initialValue`.
- `KrDatePicker` : annuler le sélecteur conserve la date en place au lieu de l'effacer, et `onTap` n'est plus appelé à l'annulation.
- `KreaticTextValidator.min3LettersValidation` vérifie la longueur minimale de 3 caractères.
- `KreaticTextValidator.validatePhone` accepte les formats `+41 79 123 45 67`, `0041…` et `079…`.

## 0.0.1

- Version initiale : `KrCommon`, `NullableDateFormat`, `KrDatePicker`, `KreaticTextValidator`, `IAgeCalculatorService`.
