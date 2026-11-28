// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get dawwar => 'دوّر';

  @override
  String get easySearch => 'دوّر بسهولة';

  @override
  String get easySearchDescription =>
      'اكتشف أفضل السيارات الجديدة والمستعملة من معارض وتجار موثوقين، واختار اللي يناسب ميزانيتك في دقايق.';

  @override
  String get compareAndDecide => 'قارن وقرر بثقة';

  @override
  String get compareAndDecideDescription =>
      'حط عربيتين جنب بعض وقارن السعر والقوة والتجهيزات، وشوف رأي الخبراء قبل ما تاخد قرارك.';

  @override
  String get maintainAndChecks => 'صيانة وفحص ومكافآت';

  @override
  String get maintainAndChecksDescription =>
      'احجز صيانة أو فحص شامل بضغطة، واجمع نقاط مع كل خدمة تستخدمها وبدّلها بخصومات.';

  @override
  String get next => 'التالي';

  @override
  String get fullCheckUp => 'فحص شامل بـ 150 نقطة';

  @override
  String get pointsWithBooking => '+200 نقطة مع كل حجز';

  @override
  String get startNow => 'ابدأ الآن';

  @override
  String get skip => 'تخطي';

  @override
  String get welcomeText => 'اكتشف أفضل السيارات الجديدة والمستعملة';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get joinUs => 'انضم الينا';

  @override
  String get enterPhoneNumber => 'ادخل رقم الهاتف';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String termsAgreement(String terms, String privacyPolicy) {
    return 'موافق على $terms و $privacyPolicy';
  }

  @override
  String get allTerms => 'جميع الشروط';

  @override
  String get thePrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get doNotHaveAccount => 'ليس لديك حساب؟';

  @override
  String get checkPhoneNumber => 'تحقق من رقم الهاتف';

  @override
  String enterTheOtpSent(String phoneNumber) {
    return 'ادخل رمز التحقق المرسل الى $phoneNumber';
  }

  @override
  String get resendTheCode => 'إعادة ارسال الرمز';

  @override
  String get wrongCodeTryAgain => 'الكود غير صحيح، حاول مرة تانية';

  @override
  String get searchCountryOrCode => 'ابحث عن الدولة او كود الدولة...';

  @override
  String invalidPhoneNumber(Object countryCode) {
    return 'رقم الهاتف غير صالح للكود $countryCode';
  }

  @override
  String get noResult => 'لا توجد نتائج';

  @override
  String get phoneRequired => 'يرجى إدخال رقم الهاتف';

  @override
  String get send => 'إرسال';

  @override
  String get errorConnection =>
      'تعذر الاتصال. يرجى التحقق من اتصالك بالإنترنت.';

  @override
  String get errorConnectionTimeout =>
      'انتهت مهلة الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get errorSendTimeout =>
      'استغرق إرسال الطلب وقتًا طويلًا. يرجى المحاولة مرة أخرى.';

  @override
  String get errorReceiveTimeout =>
      'استغرق الخادم وقتًا طويلًا للرد. يرجى المحاولة مرة أخرى.';

  @override
  String get errorBadCertificate => 'تعذر إنشاء اتصال آمن.';

  @override
  String get errorRequestCancelled => 'تم إلغاء الطلب.';

  @override
  String get errorUnknown => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get sessionExpired =>
      '.انتهت صلاحية جلستك. يرجى تسجيل الدخول مرة أخرى';

  @override
  String get languageHint =>
      '.هتتحول الشاشات لإنجليزي وتنعكس الاتجاهات تلقائيًا';

  @override
  String get completeYourData => 'أكمل بياناتك';

  @override
  String get completeYourDataSubtitle => 'ادخل بياناتك عشان نكمل تسجيل حسابك';

  @override
  String get name => 'الاسم';

  @override
  String get enterYourName => 'ادخل اسمك';

  @override
  String get optionalEmail => 'البريد الإلكتروني (اختياري)';

  @override
  String get emailInvalid => 'أدخل بريد إلكتروني صالح';

  @override
  String get nameRequired => 'الأسم مطلوب';
}
