import 'dart:collection';

import 'package:flutter/material.dart';

@immutable
class AppRoutes{
  const AppRoutes._();
  static const landing = '/landing';
  static const home = '/home';
  static const addTodo = '/addTodo';
  static const detailTodo = '/detailTodo';
}

class AppRouter{
  AppRouter({
    required WidgetBuilder rootBuilder,
    required WidgetBuilder homeBuilder,
    required WidgetBuilder addTodoBuilder,
    required WidgetBuilder detailTodoBuilder,
    String initialLocation = '/',
}): routes = {
    '/': rootBuilder,
    AppRoutes.home: homeBuilder,
    AppRoutes.addTodo: addTodoBuilder,
    AppRoutes.detailTodo: detailTodoBuilder
  };
  static void forceNavigateToLanding(BuildContext context, {Object? arguments,}) {
    Navigator.of(context,).pushNamedAndRemoveUntil(
      '/',
          (route) => false,
      arguments: arguments,
    );
  }
  final Map<String, WidgetBuilder> routes;
}
