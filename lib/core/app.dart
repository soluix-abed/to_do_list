

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:to_do_list/app/repositories/app_settings.dart';
import 'package:to_do_list/core/routing.dart';

class TodoApp extends StatefulWidget {
  final AppRouter? appRouter;
  final ThemeData? themeData;
  final List<SingleChildWidget>? providers;
  final List<SingleChildWidget>? repositories;
  final List<SingleChildWidget>? blocs;
  final ThemeData Function(BuildContext context)?themeBuilder;
  const TodoApp({
    super.key,
    this.appRouter,
    this.themeData,
    this.themeBuilder,
    this.blocs,
    this.providers,
    this.repositories
  });

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> with WidgetsBindingObserver{
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<UsernameTracker>(create: (_) => const UsernameTracker()),
        if(widget.appRouter != null)
          Provider.value(
            value: widget.appRouter,
          ),
        if (widget.repositories != null)
          ...widget.repositories!,
        if (widget.blocs != null)
          ...widget.blocs!,
        if (widget.providers != null)
          ...widget.providers!,
      ],
      child: Builder(builder: (context){
        return MaterialApp(
          title: 'ToDoApps',
          theme: widget.themeBuilder?.call(context) ??
              widget.themeData,
          onGenerateRoute: (settings){
            final routes = context.read<AppRouter?>()?.routes ?? {};
            final builder = routes[settings.name];
            return PageRouteBuilder(
                settings: settings,
                pageBuilder:(context,_,__){
                  return builder?.call(context,) ?? const Scaffold();
                }
            );
          },
        );
      })
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        break;
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.paused:
        break;
      case AppLifecycleState.detached:
        break;
      case AppLifecycleState.hidden:
        break;
    }
  }

}
