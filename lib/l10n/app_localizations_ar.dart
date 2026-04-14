// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'القائد للقهوة';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get error_generic => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get nav_home => 'الرئيسية';

  @override
  String get nav_profile => 'الملف الشخصي';

  @override
  String get auth_sign_in => 'تسجيل الدخول';

  @override
  String get auth_phone_hint => 'رقم الهاتف';

  @override
  String get auth_otp_title => 'أدخل رمز التحقق';
}
