import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/app/style/app_colors.dart';
import 'package:to_do_list/app/style/text_styles.dart';

enum ToDoScaffoldStyle{
  defaultStyle,
  darkMode,
}

class ToDoScaffold extends StatelessWidget{
  final Widget? appBar;
  final WidgetBuilder? bodyBuilder;
  final Widget? body;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Color? backgroundColor;

  const ToDoScaffold({super.key,
    this.appBar,
    this.bodyBuilder,
    this.body,
    this.floatingActionButton,
    this.backgroundColor,
    this.floatingActionButtonLocation
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final builder = bodyBuilder;
    final textColor = Colors.black;
    final textTheme = theme.textTheme.apply(
      bodyColor: textColor,
      displayColor: textColor,
      decorationColor: textColor,
    );
    final appBar = this.appBar;
    final Widget? fab = floatingActionButton != null ? floatingActionButton : null;
    final bgColor = AppColors.bgWhite;
    final appBarColor = AppColors.orangeCanceled;
    return Container(
      child: Theme(
          data: theme.copyWith(
            brightness: Brightness.light,
            appBarTheme:AppBarTheme(
              backgroundColor: Colors.transparent,
              titleTextStyle: textTheme.titleLarge,
              elevation: 0,
              titleSpacing: 24.0.w,
              toolbarHeight: 80.0.w,
              centerTitle: true
            ),
            // floatingActionButtonTheme: FloatingActionButtonThemeData(
            //   backgroundColor: AppColors.buttonSecondary,
            // ),

            textTheme: textTheme,
            scaffoldBackgroundColor: bgColor,
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.buttonPrimary,
                minimumSize: Size.fromHeight(45.0.w),
                shape:RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40.0)
                ),
                textStyle: theme.textTheme.labelLarge?.copyWith(
                    decoration: TextDecoration.none),
              )
            )
          ),
        child: AppTextStyleProvider(
          textColor: textColor,
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            // if()
            floatingActionButton: floatingActionButton,
            floatingActionButtonLocation: floatingActionButtonLocation,
            body: Builder(
              builder: (context){
                final scaffoldBody = SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                      child: Column(
                        children: [
                          if(appBar != null)
                            appBar,
                          if(builder != null)
                            Expanded(child: builder(context,),)
                          else if(body != null)
                            Expanded(child: body!,),
                          // if(floatingActionButton != null)
                          //   floatingActionButton,
                        ],
                      ),
                    )
                );
                return scaffoldBody;
              },
            ),
          ),
        ),
      ),
    );
  }
}