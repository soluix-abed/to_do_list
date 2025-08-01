
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Future<T?> showAdaptiveAlertDialog<T>({
  required BuildContext context,
  bool barrierDismissible = true,
  WidgetBuilder? titleBuilder,
  WidgetBuilder? contentBuilder,
  List<Widget>? actions,
  WidgetBuilder? dialogBuilder,
}) async {
  if (Platform.isAndroid) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: dialogBuilder ?? (context,) => AlertDialog(
        title: titleBuilder?.call(context,),
        content: contentBuilder?.call(context,),
        actions: actions,
      ),
    );
  }
  if (Platform.isIOS) {
    return showCupertinoDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: dialogBuilder ?? (context,) => CupertinoAlertDialog(
        title: titleBuilder?.call(context,),
        content: contentBuilder?.call(context,),
        actions: actions ?? [],
      ),
    );
  }
  throw StateError('Only callable on Android/iOS runtime',);
}