part of '../general/app_bloc.dart';
class AppState extends BlocState{
  // final List<Todo>? todos;
  final String? username;
  final List<Todo>? todos;
  final String selectedTabIndex;
  final Todo? editingTodo;
  AppState._({
    // this.todos,
    this.todos,
    this.selectedTabIndex = "0",
    this.editingTodo,
    this.username,
    super.isLoading,
    super.tag,
    super.error,
    super.errorTag,
  });


  AppState _copyWith({
    // List<Todo>? todos,
    String? username,
    bool isLoading = false,
    Object? tag,
    Object? error,
    Object? errorTag,
    List<Todo>? todos,
    String? selectedTabIndex,
    Todo? editingTodo
  }) {
    return AppState._(
      // todos: todos ?? this.todos,
      username: username ?? this.username,
      isLoading: isLoading,
      tag: tag,
      error: error,
      errorTag: errorTag,
      todos: todos ?? this.todos,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      editingTodo: editingTodo ?? this.editingTodo
    );
  }
}