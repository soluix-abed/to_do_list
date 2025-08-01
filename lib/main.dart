import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sodium_libs/sodium_libs.dart';
import 'package:to_do_list/app/extensions/context_extensions.dart';
import 'package:to_do_list/app/repositories/secure_storage.dart';
import 'package:to_do_list/app/routing/router.dart';
import 'package:to_do_list/app/style/text_styles.dart';
import 'package:to_do_list/core/app.dart';
import 'package:to_do_list/core/src/bloc/general/app_bloc.dart';

import 'app/style/app_colors.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.portraitUp
      ]
  );
  const fontFamily = 'Poppins';
  SodiumInit.init();
  runApp(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_,__) => TodoApp(
          appRouter: provideAppRouter(),
          providers: [
            AppTextStyles.provide(
                fontFamily: fontFamily
            ),
          ],
          repositories: [
            RepositoryProvider(
              create: (_) => AppSettingCache(),
              lazy: true,),
          ],
          blocs: [
            BlocProvider(
              create: (context) {
                final usernameCache = context.usernameCache;
                return AppBloc(usernameCache: usernameCache);
              },
              lazy: false,
            )
          ],
          themeBuilder: (context,){
            final textStyle = context.read<AppTextStyles>();
            return ThemeData(
              fontFamily: fontFamily,
              colorScheme: ColorScheme.fromSeed(seedColor: AppColors.buttonPrimary),
              cupertinoOverrideTheme: const CupertinoThemeData().copyWith(primaryColor: AppColors.buttonPrimary),
              textSelectionTheme: const TextSelectionThemeData(
                cursorColor: AppColors.buttonPrimary,
                selectionHandleColor: AppColors.buttonPrimary,
                selectionColor: AppColors.buttonAccent,
              ),
              textTheme: TextTheme(
                titleLarge: textStyle.heading1,
                bodyMedium: textStyle.regular16,
                labelLarge: textStyle.clickable,
              ).apply(
                fontFamily: fontFamily,
              ),
            );
          }
        ),
      )
  );
}
