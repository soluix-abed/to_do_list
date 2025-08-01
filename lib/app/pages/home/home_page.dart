import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/app/components/scaffold.dart';
import 'package:to_do_list/app/components/tab_bar.dart';
import 'package:to_do_list/app/pages/home/bloc/home_bloc.dart';
import 'package:to_do_list/app/pages/home/home_provider_state.dart';
import 'package:to_do_list/core/src/bloc/general/app_bloc.dart';

import '../../../core/routing.dart';
import '../../../core/src/models/todo.dart';
import '../../components/alert_dialog.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  void visitAddTodo(BuildContext context){
    print("masuk kesini ya");
    Navigator.of(context).pushNamed(AppRoutes.addTodo);
  }
  void visitDetailTodo(BuildContext context){
    print("masuk kesini ya");
    Navigator.of(context).pushNamed(AppRoutes.detailTodo);
  }

  @override
  Widget build(BuildContext context) {
    const todoStatuses = ["Not Completed", "Completed"];
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomePageProviderState()),
        // BlocProvider(create: (_) => HomeBloc())
      ],
        builder: (context, child){
          final navigateContext = context;
          return BlocListener<AppBloc, AppState>(
            listener: (_, blocstate,){
              if(blocstate.tag == "go_to_add_page"){
                visitAddTodo(context);
              }else{
                visitDetailTodo(context);
              }
            },
            listenWhen:(prevState, currState){
              return currState.tag == "go_to_add_page" || currState.tag == "go_to_detail_page";
            },
            child: ToDoScaffold(
              floatingActionButton: FloatingActionButton(
                onPressed: (){
                  context.read<AppBloc>().add(AppEvent.setEditingTodo(todo: null, isEditOrAdd: true));
                },
                child: Icon(Icons.add),
              ),
              floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
              appBar: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0.w),
                child:
                BlocSelector<AppBloc, AppState, String?>(
                    selector: (state) => state.username,
                    builder:(context, username){
                      return Text(
                          "${username}, Task List",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.black,
                          )
                      );
                    }
                ),
              ),
              body: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  BlocSelector<AppBloc, AppState, String>(
                    selector: (state) => state.selectedTabIndex,
                    builder: (context, selectedIndex) {
                      return TodoTabBar(
                        length: todoStatuses.length,
                        initialIndex: int.parse(selectedIndex),
                        tabs: todoStatuses.map((todostatus) => Text(todostatus)).toList(),
                        onTap: (idx){
                          context.read<AppBloc>().add(AppEvent.setSelectedIndex(index: idx.toString()));
                          //belum di isi
                        },
                      );
                    },
                  ),
                  SizedBox(height: 4,),
                  Expanded(
                      child: BlocSelector<AppBloc, AppState, List<Todo>?>(
                          selector: (state){
                            final showCompleted = state.selectedTabIndex == "1" ? true : false;
                            print('albert123 $showCompleted and ${state.selectedTabIndex}');
                            return state.todos?.where((todo)=>todo.status == showCompleted).toList();
                          },
                          builder: (context, filteredTodo){
                            final bloc = context.read<AppBloc>();
                            if(filteredTodo == null || filteredTodo.isEmpty){

                              return const Column(
                                children: [
                                  RSizedBox(height: 24.0,),
                                  Text("No Task Right Now")
                                ],
                              );
                            }
                            return ListView.builder(
                              itemCount: filteredTodo.length,
                              itemBuilder: (context, index) {
                                final todo = filteredTodo[index];
                                return Dismissible(
                                  key: Key(todo.id.toString()),
                                  background: Container(
                                    color: Colors.green,
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.only(left: 20),
                                    child: const Icon(Icons.check, color: Colors.white),
                                  ),
                                  secondaryBackground: Container(
                                    color: Colors.red,
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.only(right: 20),
                                    child: const Icon(Icons.delete, color: Colors.white),
                                  ),
                                  direction: todo.status ? DismissDirection.none : DismissDirection.horizontal,
                                  confirmDismiss: (direction) async {
                                    if (todo.status) {
                                      // Disable all swipe directions if already completed
                                      return false;
                                    }
                                    if (direction == DismissDirection.startToEnd) { // complete
                                      bloc.add(AppEvent.updateSelectedIndex(index: todo.id));
                                      return true;
                                    } else if (direction == DismissDirection.endToStart) { // delete
                                      showDeleteTodoAdaptiveDialog(
                                          context: context,
                                          todo: todo,
                                          onDeleteConfirmed: (){
                                            print("albert index  ${index}");
                                            bloc.add(AppEvent.deleteSelectedIndex(index: todo.id));
                                          }
                                      );
                                      return false; // hapus dari list UI
                                    }
                                    return false;
                                  },
                                  child: Card(
                                    child: ListTile(
                                      onTap: todo.status ? null : () {
                                        context.read<AppBloc>().add(AppEvent.setEditingTodo(todo: todo, isEditOrAdd: false));
                                      },
                                      title: Text(todo.title, style: TextStyle(decoration: todo.status ? TextDecoration.lineThrough : TextDecoration.none),),
                                      trailing: todo.status ? null :  PopupMenuButton<String>(onSelected: (value)  {
                                        if(value == 'edit'){
                                          context.read<AppBloc>().add(AppEvent.setEditingTodo(todo: todo, isEditOrAdd: true));
                                        }else if(value == 'delete'){
                                          showDeleteTodoAdaptiveDialog(
                                              context: context,
                                              todo: todo,
                                              onDeleteConfirmed: (){
                                                print("albert index  ${index}");
                                                bloc.add(AppEvent.deleteSelectedIndex(index: todo.id));
                                              }
                                          );
                                        }
                                      },itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                                        const PopupMenuItem<String>(value: 'edit', child: Text('Edit')),
                                        const PopupMenuItem<String>(value: 'delete', child: Text('delete')),
                                      ]
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          }
                      )
                  )
                ],
              ),
            ),
          );
        }
      );
  }
  Future<void> showDeleteTodoAdaptiveDialog({
    required BuildContext context,
    required Todo todo,
    required VoidCallback onDeleteConfirmed
  }){
    return showAdaptiveAlertDialog<bool>(
      context: context,
      barrierDismissible: false,
      titleBuilder: (context) => Text('Delete ${todo.title}'),
      contentBuilder: (context) => Text('U Sure bro?'),
      actions: [
        TextButton(
          onPressed: () {
            onDeleteConfirmed();
            Navigator.of(context).pop(true); // Mengembalikan true saat Delete ditekan
          },
          child: const Text('Delete'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(false); // Mengembalikan false saat Cancel ditekan
          },
          child: const Text('Cancel'),
        ),
      ]
    );
  }
}

