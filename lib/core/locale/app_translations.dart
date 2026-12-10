import 'package:get/get.dart';

import 'ar_ye.dart';
import 'en_us.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {'en_US': enUS, 'ar_YE': arYE};
}
