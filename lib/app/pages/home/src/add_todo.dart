import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/app/components/scaffold.dart';
import 'package:to_do_list/app/pages/home/bloc/home_bloc.dart';
import 'package:to_do_list/app/pages/home/src/add_todo_provider_state.dart';

import '../../../../core/routing.dart';
import '../../../../core/src/bloc/general/app_bloc.dart';
import '../../../../core/src/models/todo.dart';

class AddTodoPage extends StatelessWidget {
  const AddTodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => AddTodoProviderState(),
      child: Builder(builder: (context) {
        final todo = context.read<AppBloc>().state.editingTodo;
        context.read<AddTodoProviderState>().prefillFields(todo);
        // print('isi todonya: ${todo}');
        final state = context.read<AddTodoProviderState>();
        return BlocListener<AppBloc,AppState>(
          listener: (_, blocState){
            Navigator.of(context,).popUntil(
                  (route,) => route.settings.name == AppRoutes.home,
            );
            // Navigator.of(context).pop();
          },
          listenWhen: (prev,curr) {
            return curr.tag == "input_todos";
          },
          child: ToDoScaffold(
              appBar: Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0.w),
                child: Text(
                  "${state.id != null ? 'Edit' : 'Add'} Todo",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    // color: Colors.black,
                  ),
                ),
              ),
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    Form(
                      key: state.formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min, // avoids full screen height
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const RSizedBox(height: 60.0,),
                          TextFormField(
                            validator: (value){
                              if(value == null || value.isEmpty){
                                return 'please input title';
                              }
                            },
                            controller: state.titleController,
                            decoration: const InputDecoration(labelText: "input title"),
                            onChanged: (_){
                              state.formKey.currentState?.validate();
                            },
                          ),
                          const RSizedBox(height: 8.0,),
                          TextFormField(
                            minLines: 5,
                            maxLines: 7,
                            controller: state.descController,
                            decoration: const InputDecoration(labelText: "Task Description"),
                          ),
                          const RSizedBox(height: 18.0,),
                          Text('Due Date:'),
                          Row(
                            children: [
                          //   Container(
                          //   width: 150.0.w,
                          //   child: TextFormField(
                          //     readOnly: true,
                          //     controller: TextEditingController(
                          //       text: state.dueDate != null
                          //           ? '${state.dueDate!.day}/${state.dueDate!.month}/${state.dueDate!.year}'
                          //           : '',
                          //     ),
                          //     decoration: const InputDecoration(
                          //       labelText: 'Due Date',
                          //       hintText: 'Select a date',
                          //       suffixIcon: Icon(Icons.calendar_today),
                          //     ),
                          //     onTap: () async {
                          //       final picked = await showDatePicker(
                          //         context: context,
                          //         initialDate: state.dueDate ?? DateTime.now(),
                          //         firstDate: DateTime.now(),
                          //         lastDate: DateTime(2100),
                          //       );
                          //       if (picked != null) {
                          //         state.setDueDate(picked);
                          //       }
                          //     },
                          //   ),
                          // );
                              Container(
                                width: 150.0.w,
                                child: Selector<AddTodoProviderState, DateTime?>(
                                  selector: (_, state) => state.dueDate,
                                  builder: (context, _, __) {
                                    return
                                      TextFormField(
                                        readOnly: true,
                                        controller: TextEditingController(
                                          text: state.dueDate != null
                                              ? '${state.dueDate!.day}/${state.dueDate!.month}/${state.dueDate!.year}'
                                              : '',
                                        ),
                                        validator: (value){
                                          if(value == null || value.isEmpty){
                                            return 'please input due date';
                                          }
                                        },
                                        decoration: const InputDecoration(
                                          labelText: 'Due Date',
                                          hintText: 'Select a date',
                                          suffixIcon: Icon(Icons.calendar_today),
                                        ),
                                        onTap: () async {
                                          final picked = await showDatePicker(
                                            context: context,
                                            initialDate: state.dueDate ?? DateTime.now(),
                                            firstDate: DateTime.now(),
                                            lastDate: DateTime(2100),
                                          );
                                          if (picked != null) {
                                            state.setDueDate(picked);
                                          }
                                        },
                                      );
                                  },
                                ),
                              ),
                              RSizedBox(height: 4.0,),
                            ],
                          ),
                          RSizedBox(height: 8.0,),
                          DropdownButtonFormField<TodoCategory>(
                            value: state.category,
                            decoration: const InputDecoration(labelText: 'Category'),
                            items: TodoCategory.values.map((cat) {
                              return DropdownMenuItem(
                                value: cat,
                                child: Text(cat.name.toUpperCase()),
                              );
                            }).toList(),
                            onChanged: (value) => {
                              state.setCategory(value),
                              print(state.category),
                              state.formKey.currentState?.validate()
                            },
                            validator: (value) =>
                            value == null ? 'Select a category' : null,
                          ),
                          const SizedBox(height: 12),

                          // if dropdown == company
                          Selector<AddTodoProviderState, bool>(
                            selector: (_, state) => state.category == TodoCategory.work,
                            builder: (context, isVisible, _) {
                              return Visibility(
                                visible: isVisible,
                                child: TextFormField(
                                  controller: state.companyController,
                                  decoration: const InputDecoration(labelText: 'Company Name'),
                                  validator: (value){
                                    if(state.category == TodoCategory.work && (value == null || value.isEmpty)){
                                      return 'please input company name';
                                    }
                                  },
                                  onChanged: (val) =>
                                  {
                                    context
                                        .read<AddTodoProviderState>()
                                        .companyName = val,
                                    state.formKey.currentState?.validate()
                                  },
                                ),
                              );
                            },
                          ),
                          RSizedBox(height: 12.0),
                          Text("Priority Level :"),
                          Selector<AddTodoProviderState, TodoPriority?>(
                              selector: (_, state) => state.priority,
                              builder: (context, selectedPriority, __){
                                return FormField(
                                  validator: (value){
                                    print('ini valuenya ya $selectedPriority');
                                    if(selectedPriority == null){
                                      return 'not important?';
                                    }
                                  },
                                  builder:(formFieldState){
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                          Row(
                                          children: [
                                            Column(
                                                children: [
                                                  Radio<TodoPriority>(
                                                    value: TodoPriority.low,
                                                    groupValue: selectedPriority,
                                                    onChanged: (TodoPriority? value) {
                                                      state.setPriority(value);
                                                      formFieldState.didChange(value);
                                                    },
                                                  ),
                                                  const Text('Low'),
                                                ]
                                            ),
                                            RSizedBox(width: 20.0),
                                            Column(
                                                children: [
                                                  Radio<TodoPriority>(
                                                    value: TodoPriority.medium,
                                                    groupValue: selectedPriority,
                                                    onChanged: (TodoPriority? value) {
                                                      state.setPriority(value);
                                                      formFieldState.didChange(value);
                                                    },
                                                  ),
                                                  const Text('Medium'),
                                                ]
                                            ),
                                            RSizedBox(width: 20.0),
                                            Column(
                                                children: [
                                                  Radio<TodoPriority>(
                                                    value: TodoPriority.high,
                                                    groupValue: selectedPriority,
                                                    onChanged: (TodoPriority? value) {
                                                      state.setPriority(value);
                                                      formFieldState.didChange(value);
                                                    },
                                                  ),
                                                  const Text('high'),
                                                ]
                                            ),
                                          ],
                                        ),
                                        if(formFieldState.hasError)
                                          Text(formFieldState.errorText!, style: const TextStyle(color: Colors.red),)
                                      ]
                                    );
                                  }
                                );
                              }
                          )
                        ],
                      ),
                    ),
                    const RSizedBox(height: 16.0,),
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
                              child: const Text("Cancel", style: TextStyle(color: Colors.red),)
                          ),
                        ),
                        RSizedBox(width: 8,),
                        Container(
                          width: 120.0.w,
                          child: ElevatedButton(
                              onPressed: (){
                                final formState = state.formKey.currentState;
                                if(formState !=  null && formState.validate() && state.priority != null){
                                  final id = state.id;
                                  final title = state.titleController.text;
                                  final dueDate = state.dueDate;
                                  final category = state.category;
                                  final company = state.companyController.text;
                                  final desc = state.descController.text;
                                  final priority = state.priority;
                                  context.read<AppBloc>().add(AppEvent.setTodoModel(id: id,title: title, dueDate: dueDate!, category: category!, priority: priority!, desc: desc, companyName: company));
                                }
                              },
                              child: const Text("Ok")
                          ),
                        )
                      ],
                    )
                    // elevated button
                  ],
                ),
              )
          ),
        );
      }),
    );
  }
}