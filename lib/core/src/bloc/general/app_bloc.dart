
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_list/core/src/bloc/bloc_extension.dart';
import 'package:to_do_list/core/src/repositories/secure_storages.dart';
import 'package:to_do_list/core/src/bloc/bases/bloc_state.dart';
import 'package:to_do_list/core/src/models/todo.dart';

import '../../../../app/repositories/app_settings.dart';
part 'app_state.dart';
part 'app_event.dart';

class AppBloc extends DisposingBloc<AppEvent, AppState> {
  @protected
  final UsernameTracker? usernameCache;
  AppBloc({
    this.usernameCache
  }): super(
    AppState._(
    ),

  ){
    on<_GetUsernameFromSharedPref>(_onGetUsernameFromSharedPref);
    on<_SetUsernameToSharedPref>(_onSetUsernameToSharedPref);

    on<_SetSelectedIndex>(_onSetSelectedIndex);
    on<_DeleteSelectedIndex>(_onDeleteSelecetedIndex);
    on<_UpdateSelectedIndex>(_onUpdateSelectedIndex);
    on<_SetTodoModel>(_onSetTodoModel);
    on<_SetEditingTodo>(_onSetEditingTodo);
    on<_ClearEditingTodo>(_onClearToDo);
  }
  void _loading(
      Emitter<AppState> emit, {
        Object? tag,
      }) {
    emit(
      state._copyWith(
        isLoading: true,
        tag: tag,
      ),
    );
  }
  Future<void> _onGetUsernameFromSharedPref(
      _GetUsernameFromSharedPref event,
      Emitter<AppState> emit,
      ) async {
    final username = await usernameCache?.readValue();
    emit(state._copyWith(username: username));
  }

  Future<void> _onSetUsernameToSharedPref(
      _SetUsernameToSharedPref event,
      Emitter<AppState> emit,
      ) async {
    final username = event.username;
    await usernameCache?.setValue(username);

    emit(state._copyWith(username: username));
  }

  void _onSetSelectedIndex(_SetSelectedIndex event,
      Emitter<AppState> emit){
    emit(state._copyWith(
        selectedTabIndex: event.selectedIndex
    ));
  }
  void _onDeleteSelecetedIndex(_DeleteSelectedIndex event, Emitter<AppState> emit){
    if(state.todos!.any((todo) => todo.id == event.selectedIndex)){
      final deleteTodos = List<Todo>.from(state.todos!)
        ..removeWhere((todo) => todo.id == event.selectedIndex);
      emit(state._copyWith(todos: deleteTodos));
    }
  }
  void _onUpdateSelectedIndex(_UpdateSelectedIndex event, Emitter<AppState> emit){
    final todo = state.todos;
    if(todo != null){
      final index = getIndex(event.selectedIndex, state.todos);
      print("selectedIndex = ${event.selectedIndex} and ${state.todos}");
      final updatedTodos = List<Todo>.from(todo);
      final oldTodo = updatedTodos[index];
      final updatedTodo = oldTodo.copyWith(status: true);
      updatedTodos[index] = updatedTodo;
      emit(state._copyWith(todos: updatedTodos, tag: "todoCompleted"));
    }
  }
  int getIndex(String id, List<Todo>? todos) {
    if(todos == null) return -1;
    return todos.indexWhere((todo) => todo.id == id);
  }
  String getNextStringId(List<Todo>? todos) { // generate id
    if (todos == null || todos.isEmpty) return '1';

    final maxId = todos
        .map((t) => int.tryParse(t.id) ?? 0)
        .reduce((a, b) => a > b ? a : b);

    return (maxId + 1).toString();
  }
  void _onSetTodoModel(_SetTodoModel event, Emitter<AppState> emit){
    final todo = Todo(
      id: event.id ?? getNextStringId(state.todos),
      title: event.title,
      desc: event.desc,
      dueDate: event.dueDate,
      category: event.category,
      companyName: event.companyName,
      priority: event.priority
    );
    if(event.id != null){
      final index = getIndex(event.id!, state.todos);
      print("selectedIndex = ${event.id} and ${state.todos}");
      final updatedTodos = List<Todo>.from(state.todos ?? []);
      final oldTodo = updatedTodos[index];
      final updatedTodo = oldTodo.copyWith(
          title: todo.title,
          desc: todo.desc,
          status: todo.status,
          category: todo.category,
          companyName: todo.companyName,
          dueDate: todo.dueDate,
          priority: todo.priority,
      );
      updatedTodos[index] = updatedTodo;
      emit(state._copyWith(todos: updatedTodos, tag: "input_todos"));
    }else{
      final addNewTodo = List<Todo>.from(state.todos ?? [])..add(todo);
      emit(state._copyWith(todos: addNewTodo, tag: "input_todos"));
    }

  }
  void _onSetEditingTodo(_SetEditingTodo event, Emitter<AppState> emit) {
    if(event.isEditOrAdd){
      emit(state._copyWith(editingTodo: event.todo, tag: "go_to_add_page"));
    }else{
      emit(state._copyWith(editingTodo: event.todo, tag: "go_to_detail_page"));
    }

  }
  void _onClearToDo(_ClearEditingTodo event, Emitter<AppState> emit){
    emit(state._copyWith(editingTodo: null));
  }
}



