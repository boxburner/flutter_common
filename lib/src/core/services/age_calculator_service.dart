import 'package:injectable/injectable.dart';
import 'package:kreatic_common/src/core/services/interface/i_age_calculator_service.dart';

@Injectable(as: IAgeCalculatorService)
class AgeCalculatorService implements IAgeCalculatorService {
  @override
  int getAgeFromDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final age = now.year - dateTime.year;
    if (now.month < dateTime.month) {
      return age - 1;
    } else if (now.month == dateTime.month) {
      if (now.day < dateTime.day) {
        return age - 1;
      }
    }
    return age;
  }
}
