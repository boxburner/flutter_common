import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:kreatic_common/kreatic_common.config.dart';

export 'src/common.dart' show KrCommon;
export 'src/core/services/interface/i_age_calculator_service.dart' show IAgeCalculatorService;
export 'src/presentation/kreatic_text_validator.dart' show KreaticTextValidator;
// Create a "main" library file directly under lib, lib/<package-name>.dart, that exports all of the public APIs.

final krCommonGetIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init', 
  preferRelativeImports: false, 
  asExtension: true, 
)
class KreaticCommon {
  KreaticCommon() {
    configureDependencies();
  }

  void configureDependencies() => krCommonGetIt.init();
}