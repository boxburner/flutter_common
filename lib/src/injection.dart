import 'package:injectable/injectable.dart';

/// Point d'ancrage pour `injectable_generator`, qui génère
/// `KreaticCommonPackageModule` dans `injection.module.dart`.
///
/// Après toute modification d'une classe annotée, lancer :
/// `dart run build_runner build --delete-conflicting-outputs`
@InjectableInit.microPackage()
void initMicroPackage() {}
