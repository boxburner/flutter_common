import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:kreatic_common/kreatic_common.config.dart';

export 'src/common.dart' show KrCommon;
export 'src/core/services/interface/i_age_calculator_service.dart'
    show IAgeCalculatorService;
export 'src/presentation/kreatic_text_validator.dart' show KreaticTextValidator;
export 'src/nullable_date_format.dart' show NullableDateFormat;
export 'src/presentation/kr_date_picker.dart' show KrDatePicker;
export 'src/kr_typedef.dart';
// Create a "main" library file directly under lib, lib/<package-name>.dart, that exports all of the public APIs.

final krCommonGetIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: false,
  asExtension: true,
)
void configureDependencies() => krCommonGetIt.init();

class KreaticCommon {
  KreaticCommon() {
    configureDependencies();
  }
}
