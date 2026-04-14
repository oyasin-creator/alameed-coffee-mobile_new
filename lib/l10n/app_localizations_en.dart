// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Al Ameed Coffee';

  @override
  String get loading => 'Loading...';

  @override
  String get error_generic => 'Something went wrong. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get nav_home => 'Home';

  @override
  String get nav_profile => 'Profile';

  @override
  String get auth_sign_in => 'Sign In';

  @override
  String get auth_phone_hint => 'Phone Number';

  @override
  String get auth_otp_title => 'Enter OTP';
}
