// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'घर से';

  @override
  String get navHome => 'होम';

  @override
  String get navSearch => 'खोज';

  @override
  String get navCart => 'कार्ट';

  @override
  String get navOrders => 'ऑर्डर';

  @override
  String get navAccount => 'खाता';

  @override
  String get commonRetry => 'फिर से कोशिश करें';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonSave => 'सहेजें';

  @override
  String get commonContinue => 'जारी रखें';

  @override
  String get offlineBanner => 'आप ऑफ़लाइन हैं · डेटा पुराना हो सकता है';
}
