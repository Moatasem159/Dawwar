import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @dawwar.
  ///
  /// In ar, this message translates to:
  /// **'دوّر'**
  String get dawwar;

  /// No description provided for @easySearch.
  ///
  /// In ar, this message translates to:
  /// **'دوّر بسهولة'**
  String get easySearch;

  /// No description provided for @easySearchDescription.
  ///
  /// In ar, this message translates to:
  /// **'اكتشف أفضل السيارات الجديدة والمستعملة من معارض وتجار موثوقين، واختار اللي يناسب ميزانيتك في دقايق.'**
  String get easySearchDescription;

  /// No description provided for @compareAndDecide.
  ///
  /// In ar, this message translates to:
  /// **'قارن وقرر بثقة'**
  String get compareAndDecide;

  /// No description provided for @compareAndDecideDescription.
  ///
  /// In ar, this message translates to:
  /// **'حط عربيتين جنب بعض وقارن السعر والقوة والتجهيزات، وشوف رأي الخبراء قبل ما تاخد قرارك.'**
  String get compareAndDecideDescription;

  /// No description provided for @maintainAndChecks.
  ///
  /// In ar, this message translates to:
  /// **'صيانة وفحص ومكافآت'**
  String get maintainAndChecks;

  /// No description provided for @maintainAndChecksDescription.
  ///
  /// In ar, this message translates to:
  /// **'احجز صيانة أو فحص شامل بضغطة، واجمع نقاط مع كل خدمة تستخدمها وبدّلها بخصومات.'**
  String get maintainAndChecksDescription;

  /// No description provided for @next.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get next;

  /// No description provided for @fullCheckUp.
  ///
  /// In ar, this message translates to:
  /// **'فحص شامل بـ 150 نقطة'**
  String get fullCheckUp;

  /// No description provided for @pointsWithBooking.
  ///
  /// In ar, this message translates to:
  /// **'+200 نقطة مع كل حجز'**
  String get pointsWithBooking;

  /// No description provided for @startNow.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الآن'**
  String get startNow;

  /// No description provided for @skip.
  ///
  /// In ar, this message translates to:
  /// **'تخطي'**
  String get skip;

  /// No description provided for @welcomeText.
  ///
  /// In ar, this message translates to:
  /// **'اكتشف أفضل السيارات الجديدة والمستعملة'**
  String get welcomeText;

  /// No description provided for @login.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get login;

  /// No description provided for @createAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get createAccount;

  /// No description provided for @joinUs.
  ///
  /// In ar, this message translates to:
  /// **'انضم الينا'**
  String get joinUs;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'ادخل رقم الهاتف'**
  String get enterPhoneNumber;

  /// No description provided for @phoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phoneNumber;

  /// No description provided for @termsAgreement.
  ///
  /// In ar, this message translates to:
  /// **'موافق على {terms} و {privacyPolicy}'**
  String termsAgreement(String terms, String privacyPolicy);

  /// No description provided for @allTerms.
  ///
  /// In ar, this message translates to:
  /// **'جميع الشروط'**
  String get allTerms;

  /// No description provided for @thePrivacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get thePrivacyPolicy;

  /// No description provided for @doNotHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب؟'**
  String get doNotHaveAccount;

  /// No description provided for @checkPhoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من رقم الهاتف'**
  String get checkPhoneNumber;

  /// No description provided for @enterTheOtpSent.
  ///
  /// In ar, this message translates to:
  /// **'ادخل رمز التحقق المرسل الى {phoneNumber}'**
  String enterTheOtpSent(String phoneNumber);

  /// No description provided for @resendTheCode.
  ///
  /// In ar, this message translates to:
  /// **'إعادة ارسال الرمز'**
  String get resendTheCode;

  /// No description provided for @wrongCodeTryAgain.
  ///
  /// In ar, this message translates to:
  /// **'الكود غير صحيح، حاول مرة تانية'**
  String get wrongCodeTryAgain;

  /// No description provided for @searchCountryOrCode.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن الدولة او كود الدولة...'**
  String get searchCountryOrCode;

  /// No description provided for @invalidPhoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف غير صالح للكود {countryCode}'**
  String invalidPhoneNumber(Object countryCode);

  /// No description provided for @noResult.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج'**
  String get noResult;

  /// No description provided for @phoneRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال رقم الهاتف'**
  String get phoneRequired;

  /// No description provided for @send.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get send;

  /// No description provided for @errorConnection.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الاتصال. يرجى التحقق من اتصالك بالإنترنت.'**
  String get errorConnection;

  /// No description provided for @errorConnectionTimeout.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مهلة الاتصال. يرجى المحاولة مرة أخرى.'**
  String get errorConnectionTimeout;

  /// No description provided for @errorSendTimeout.
  ///
  /// In ar, this message translates to:
  /// **'استغرق إرسال الطلب وقتًا طويلًا. يرجى المحاولة مرة أخرى.'**
  String get errorSendTimeout;

  /// No description provided for @errorReceiveTimeout.
  ///
  /// In ar, this message translates to:
  /// **'استغرق الخادم وقتًا طويلًا للرد. يرجى المحاولة مرة أخرى.'**
  String get errorReceiveTimeout;

  /// No description provided for @errorBadCertificate.
  ///
  /// In ar, this message translates to:
  /// **'تعذر إنشاء اتصال آمن.'**
  String get errorBadCertificate;

  /// No description provided for @errorRequestCancelled.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء الطلب.'**
  String get errorRequestCancelled;

  /// No description provided for @errorUnknown.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ ما. يرجى المحاولة مرة أخرى.'**
  String get errorUnknown;

  /// No description provided for @sessionExpired.
  ///
  /// In ar, this message translates to:
  /// **'.انتهت صلاحية جلستك. يرجى تسجيل الدخول مرة أخرى'**
  String get sessionExpired;

  /// No description provided for @languageHint.
  ///
  /// In ar, this message translates to:
  /// **'.هتتحول الشاشات لإنجليزي وتنعكس الاتجاهات تلقائيًا'**
  String get languageHint;

  /// No description provided for @completeYourData.
  ///
  /// In ar, this message translates to:
  /// **'أكمل بياناتك'**
  String get completeYourData;

  /// No description provided for @completeYourDataSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'ادخل بياناتك عشان نكمل تسجيل حسابك'**
  String get completeYourDataSubtitle;

  /// No description provided for @name.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get name;

  /// No description provided for @enterYourName.
  ///
  /// In ar, this message translates to:
  /// **'ادخل اسمك'**
  String get enterYourName;

  /// No description provided for @optionalEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني (اختياري)'**
  String get optionalEmail;

  /// No description provided for @emailInvalid.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريد إلكتروني صالح'**
  String get emailInvalid;

  /// No description provided for @nameRequired.
  ///
  /// In ar, this message translates to:
  /// **'الأسم مطلوب'**
  String get nameRequired;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
