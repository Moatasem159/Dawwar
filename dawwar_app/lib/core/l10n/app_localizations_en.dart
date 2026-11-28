// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get dawwar => 'Dawwar';

  @override
  String get easySearch => 'Search with ease';

  @override
  String get easySearchDescription =>
      'Discover the best new and used cars from trusted sellers and dealers, and choose the one that fits your budget—all in a matter of minutes.';

  @override
  String get compareAndDecide => 'Compare and decide with confidence';

  @override
  String get compareAndDecideDescription =>
      'Place two cars side by side, compare their price, power, and features, and check expert opinions before making your decision.';

  @override
  String get maintainAndChecks => 'Maintenance, inspection, and rewards';

  @override
  String get maintainAndChecksDescription =>
      'Book maintenance or a comprehensive inspection with a single tap, earn points with every service you use, and redeem them for discounts.';

  @override
  String get next => 'Next';

  @override
  String get fullCheckUp => 'Comprehensive check-up for 150 points';

  @override
  String get pointsWithBooking => '+200 points with every booking';

  @override
  String get startNow => 'Start now';

  @override
  String get skip => 'Skip';

  @override
  String get welcomeText => 'Discover the best new and used cars';

  @override
  String get login => 'Login';

  @override
  String get createAccount => 'Create account';

  @override
  String get joinUs => 'Join us';

  @override
  String get enterPhoneNumber => 'Enter phone number';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String termsAgreement(String terms, String privacyPolicy) {
    return 'I agree to $terms and $privacyPolicy';
  }

  @override
  String get allTerms => 'all terms';

  @override
  String get thePrivacyPolicy => 'the privacy policy';

  @override
  String get doNotHaveAccount => 'Don\'t have account?';

  @override
  String get checkPhoneNumber => 'Check your phone number';

  @override
  String enterTheOtpSent(String phoneNumber) {
    return 'Enter the code sent to $phoneNumber';
  }

  @override
  String get resendTheCode => 'Resend the code';

  @override
  String get wrongCodeTryAgain => 'Wrong code, try again';

  @override
  String get searchCountryOrCode => 'Search country or code…';

  @override
  String invalidPhoneNumber(Object countryCode) {
    return 'phone number is not valid for region $countryCode';
  }

  @override
  String get noResult => 'No result';

  @override
  String get phoneRequired => 'Please enter your phone number';

  @override
  String get send => 'Send';

  @override
  String get errorConnection =>
      'Unable to connect. Please check your internet connection.';

  @override
  String get errorConnectionTimeout =>
      'The connection timed out. Please try again.';

  @override
  String get errorSendTimeout =>
      'Sending the request took too long. Please try again.';

  @override
  String get errorReceiveTimeout =>
      'The server took too long to respond. Please try again.';

  @override
  String get errorBadCertificate =>
      'A secure connection could not be established.';

  @override
  String get errorRequestCancelled => 'The request was cancelled.';

  @override
  String get errorUnknown => 'Something went wrong. Please try again.';

  @override
  String get sessionExpired =>
      'Your session has expired. Please sign in again.';

  @override
  String get languageHint =>
      'Screens will switch to Arabic and layouts will flip automatically.';

  @override
  String get completeYourData => 'Complete your data';

  @override
  String get completeYourDataSubtitle =>
      'Enter your details to complete your account registration.';

  @override
  String get name => 'Name';

  @override
  String get enterYourName => 'Enter your name';

  @override
  String get optionalEmail => 'E-mail (Optional)';

  @override
  String get emailInvalid => 'Enter a valid email address';

  @override
  String get nameRequired => 'Nickname is required';
}
