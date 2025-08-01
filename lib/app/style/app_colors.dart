import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

@immutable
class AppColors {
  const AppColors._();

  static const blue = Color(0xFF0066B3);
  static const tosca = Color(0xFF00A6B5);
  static const darkBlue = Color(0xFF182B42);
  static const greyWhite = Color(0xFFF2F5F9);
  static const bgShader = Color(0xAF26B1B2);
  static const bgWhite = Color(0xFFF4F7FB);
  static const bgBlue = Color(0xFFE7EEF8);

  static const danger = Color(0xFFEB5757);
  static const success = Color(0xFF52D596);
  static const goldHistorySuccess = Color(0xFF77D481);
  static const info = Color(0xFF60CFE0);
  static const warning = Color(0xFFFFAE36);

  static const link = tosca;
  static const iconText = Color(0xFF4E6888);
  static const keyText = Color(0xFF557296);
  static const valueText = Color(0xFF2E3E51);

  static const buttonPrimary = Color(0xFF00AAFF);
  static const buttonAccent = info;
  static const buttonSecondary = Color(0xFFFFE600);

  static const bodyCard = Color(0xFFF2F7FD);

  static const textDark2 = Color(0xFF6A8094);
  static const bNavTextInactive = Color(0xFFA5B3C3);
  static const inputLabel = Color(0xFF212529);
  static const textField = Color(0xFF121212);
  static const inputBorder = Color(0xFFE9ECEF);
  static const inputBorderFocused = buttonPrimary;
  static const otpFieldBackground = inputBorder;
  static const otpFieldBorder = inputBorder;
  static const otpFieldBorderActive = buttonPrimary;
  static const inputHint = Color(0xFF96A4B7);
  static const inputLabelOptional = inputHint;

  static const circleAvatarBackground = buttonPrimary;
  static const circleAvatarAlternative = Color(0xFFE9EEF7);

  static const buttonTabsBackground = inputBorder;
  static const buttonTabInactiveText = Color(0xFF8D9CB2);

  static const dataReviewSeparator = Color(0xFFDFE2E7);
  static const dataReviewLabel = Color(0xFF99A4AD);

  static const primaryMutted = Color(0xFFE4EBF5);
  static const inactiveSwitch = primaryMutted;

  static const arrowOthers = Color(0xFFEBEFF4);

  static const cardBackground = Color(0xFFE4EFFB);

  static const readOnlyTextField = Color(0xFFE0E0E1);

  static const emailVerifyNotification = Color(0xFFFFC1C1);

  static const greenActive = Color(0xFF08BC5B);
  static const orangeCanceled = Color(0xFFFF7F0F);
  static const redFailed = Color(0XFFFF0000);

  static const greenPositive = Color(0xFF31BF7B);
  static const redNegative = Color(0xFFF53434);

  static const inboxIconBackground = Color(0xFFE3E9F1);
  static const inboxPeriodBackground = Color(0xFFDBF0FA);

  static const lightBlue = Color(0xFF0066B3);
  static const greyishBlue = Color(0xFFDAE3F1);
  static const darkGrey = Color(0xFFB2B2B2);
  static const greySubtitle = Color(0xFF7788A2);

  static Color sliderInactive = buttonPrimary.withOpacity(0.17,);

  static const LinearGradient primaryGradient = LinearGradient(colors: [
    buttonPrimary,
    bgShader,
  ], begin: Alignment.centerLeft, end: Alignment.centerRight);

  static const LinearGradient buttonGradient = LinearGradient(colors: [
    bgShader,
    buttonPrimary,
  ], begin: Alignment.centerRight, end: Alignment.centerLeft);

  static const LinearGradient homeCardGradient = buttonGradient;
  static const LinearGradient goldFinanceAccGradient = LinearGradient(colors: [
    Color(0xFFE9AE68),
    Color(0xFFD7821E),
  ], stops: [
    0.0,
    0.9
  ], begin: Alignment(1.0, 0.8), end: Alignment(0.0, 0.33));

  static const Color goldAccountText = Color(0xFFEC930D);

  static const LinearGradient fundSourceCardGradient = LinearGradient(colors: [
    Color(0xFF3298E5),
    lightBlue,
  ], begin: Alignment(0.0, 0.375), end: Alignment(1.0, 0.625));

  static const LinearGradient documentIconGradient = LinearGradient(colors: [
    Color(0xFFE8CD88),
    Color(0xFFDDB03B),
  ], stops: [
    0.3,
    0.9
  ], begin: Alignment(1.0, 0.6), end: Alignment(0.0, 0.3));
}
