import 'package:to_do_list/app/pages/home/src/add_todo.dart';
import 'package:to_do_list/app/pages/home/src/detail_todo.dart';
import 'package:to_do_list/core/routing.dart';

import '../pages/general/landing_page.dart';
import '../pages/home/home_page.dart';

late final _router = AppRouter(
    rootBuilder: (_) => const LandingPage(),
  homeBuilder: (_) => const HomePage(),
  addTodoBuilder: (_) => const AddTodoPage() ,
  detailTodoBuilder: (_) => const DetailTodoPage()
);

AppRouter provideAppRouter() {
  return _router;
}