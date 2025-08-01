import 'package:flutter/foundation.dart' show Key, immutable;
import 'package:flutter/painting.dart' show Color, FontWeight, TextDecoration, TextStyle;
import 'package:flutter/widgets.dart' show BuildContext, StatelessWidget, Widget, WidgetBuilder;
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:mybcas/app/styles/app_colors.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';

@immutable
class AppTextStyles {

  AppTextStyles._({
    this.fontFamily,
    this.color,
  });

  /// Typically used as [AppBar]'s title
  late final heading1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24.0.sp,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.darkBlue,
  );

  /// Typically used for: promotion titles, favourite transaction title
  late final subHeading = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20.0.sp,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.darkBlue,
  );

  // TODO: Name required
  /// Typically for Inbox's notification, or for normal bold text
  late final semiBold16 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0.sp,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.darkBlue,
  );

  late final bold16 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0.sp,
    fontWeight: FontWeight.bold,
    color: color ?? AppColors.darkBlue,
  );

  /// TextField usage
  late final textFieldLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.inputLabel,
  );

  late final medium16 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0.sp,
    fontWeight: FontWeight.w500,
    color: color ?? AppColors.darkBlue,
  );

  /// Default [TextStyle]
  late final regular16 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0.sp,
    color: color ?? AppColors.darkBlue,
  );

  // TODO: Formal name required
  /// Text Button
  late final clickable = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0.sp,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.link,
    decorationColor: color ?? AppColors.link,
    decoration: TextDecoration.underline,
  );

  // TODO: Name required
  /// For price displays, or common text
  late final semiBold14 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.0.sp,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.darkBlue,
  );

  // TODO: Name required
  /// For Inbox's description
  late final medium14 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.0.sp,
    fontWeight: FontWeight.w500,
    color: color ?? AppColors.darkBlue,
  );

  // TODO: Name required
  late final regular14 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.0.sp,
    color: color ?? AppColors.darkBlue,
  );

  late final regular12 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.0.sp,
    color: color ?? AppColors.darkBlue,
  );

  // TODO: Name required
  /// For transaction's date/time displays
  late final medium12 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.0.sp,
    fontWeight: FontWeight.w500,
    color: color ?? AppColors.iconText,
  );

  /// Typically used for accompany icons, or common text
  late final iconText = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.0.sp,
    fontWeight: FontWeight.w500,
    color: color ?? AppColors.iconText,
  );

  late final error = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.0.sp,
    color: color ?? AppColors.danger,
  );

  static Provider<AppTextStyles> provide({
    String? fontFamily,
    Color? textColor,
    Widget? child,
  }) => Provider(
    create: (_) => AppTextStyles._(
      fontFamily: fontFamily,
      color: textColor,
    ),
    child: child,
  );

  static AppTextStyles of(BuildContext context,) {
    return context.read<AppTextStyles>();
  }

  final String? fontFamily;
  final Color? color;
}

class AppTextStyleProvider extends StatelessWidget {

  const AppTextStyleProvider({
    super.key,
    this.fontFamily,
    this.textColor,
    this.builder,
    this.child,
  });

  final String? fontFamily;
  final Color? textColor;
  final WidgetBuilder? builder;
  final Widget? child;

  @override
  Widget build(BuildContext context) {

    final existingStyles = context.read<AppTextStyles?>();

    return AppTextStyles.provide(
      fontFamily: fontFamily ?? existingStyles?.fontFamily,
      textColor: textColor ?? existingStyles?.color,
      child: builder?.call(context,) ?? child,
    );
  }
}

extension CTextStyle on TextStyle {

  TextStyle colored(Color color,) => copyWith(
    color: color,
  );

  TextStyle get white => colored(const Color(0xFFFFFFFF,),);
}