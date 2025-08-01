import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/app/components/scaffold.dart';
import 'package:to_do_list/app/pages/home/src/detail_todo_provider_state.dart';
import 'package:to_do_list/core/src/bloc/general/app_bloc.dart';
import 'package:to_do_list/core/src/models/todo.dart';

import '../../../../core/routing.dart';

class DetailTodoPage extends StatelessWidget {
  const DetailTodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => DetailTodoProviderState(),
      child: Builder(builder: (context){
        final todo = context.read<AppBloc>().state.editingTodo;
        context.read<DetailTodoProviderState>().prefillFields(todo);
        // print('isi todonya: ${todo}');
        final state = context.read<DetailTodoProviderState>();
        return BlocListener<AppBloc,AppState>(
          listener: (_, state) => Navigator.of(context,).popUntil(
                (route,) => route.settings.name == AppRoutes.home,
          ),
          // Navigator.of(context).pop,
          listenWhen: (prev,curr){
            return curr.tag == "todoCompleted";
          },
          child: ToDoScaffold(
            appBar: Padding(
              padding: EdgeInsets.symmetric(vertical: 24.0.w),
              child: Text(
                "Detail Todo",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  // color: Colors.black,
                ),
              ),
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  Text("Title: ${state.title}"),
                  RSizedBox(height: 12.0.w,),
                  Text("Desc: ${state.desc ?? ''}"),
                  RSizedBox(height: 12.0.w,),
                  Text(
                  state.dueDate != null ? 'Due Date: ${state.dueDate?.day}/${state.dueDate?.month}/${state.dueDate?.year}': 'No Date Selected'
                  ),
                  Text("Category: ${state.category?.name}"),
                  RSizedBox(height: 12.0.w,),
                  state.category == TodoCategory.work ? Text(
                      "Company: ${state.companyName ?? ''}"
                  ) : const SizedBox.shrink(),
                  RSizedBox(height: 12.0.w,),
                  Text("Priority: ${state.priority?.name}"),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 120.0.w,
                        child: ElevatedButton(
                            onPressed: (){
                              Navigator.of(context,).popUntil(
                                    (route,) => route.settings.name == AppRoutes.home,
                              );
                              // Navigator.of(context).pop();
                            },
                            child: const Text("Close", style: TextStyle(color: Colors.red),)
                        ),
                      ),
                      RSizedBox(width: 8,),
                      Container(
                        width: 120.0.w,
                        child: ElevatedButton(
                            onPressed: (){
                              context.read<AppBloc>().add(AppEvent.updateSelectedIndex(index: state.id!));
                              },
                            child: const Text("Complete")
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
