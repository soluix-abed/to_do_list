part of '../general/app_bloc.dart';

abstract class AppEvent{
  const AppEvent();

  factory AppEvent.getUsernameFromSharedPref() => const _GetUsernameFromSharedPref();
  factory AppEvent.setUsernameToSharedPref({required String username}) =>  _SetUsernameToSharedPref(username);
  factory AppEvent.setSelectedIndex({required String index}) => _SetSelectedIndex(index);
  factory AppEvent.deleteSelectedIndex({required String index}) => _DeleteSelectedIndex(index);
  factory AppEvent.updateSelectedIndex({required String index}) => _UpdateSelectedIndex(index);
  factory AppEvent.setEditingTodo({required Todo? todo, required bool isEditOrAdd }) => _SetEditingTodo(todo, isEditOrAdd);
  factory AppEvent.clearEditingTodo() => const _ClearEditingTodo();
  factory AppEvent.setTodoModel({
    String? id,
    required String title,
    String? desc,
    required DateTime dueDate,
    required TodoCategory category,
    String? companyName,
    required TodoPriority priority,
  }) => _SetTodoModel(
    id,
    title,
    desc,
    dueDate,
    category,
    companyName,
    priority
  );

  factory AppEvent.sessionInvalidate({
    bool reset = false
  }) => _AppSessionInvalidate(reset);
}

class _GetUsernameFromSharedPref  extends AppEvent{
  const _GetUsernameFromSharedPref();
}

class _SetUsernameToSharedPref extends AppEvent{
  const _SetUsernameToSharedPref(this.username);
  final String username;
}

class _AppSessionInvalidate extends AppEvent{
  final bool reset;
  const _AppSessionInvalidate(
      this.reset,
      );
}
class _SetSelectedIndex  extends AppEvent{
  const _SetSelectedIndex(this.selectedIndex);
  final String selectedIndex;
}
class _DeleteSelectedIndex  extends AppEvent{
  const _DeleteSelectedIndex(this.selectedIndex);
  final String selectedIndex;
}
class _UpdateSelectedIndex extends AppEvent{
  const _UpdateSelectedIndex(this.selectedIndex);
  final String selectedIndex;
}
class _SetTodoModel extends AppEvent{
  const _SetTodoModel(this.id, this.title, this.desc, this.dueDate, this.category, this.companyName, this.priority);
  final String? id;
  final String title;
  final String? desc;
  final DateTime dueDate;
  final TodoCategory category;
  final String? companyName;
  final TodoPriority priority;
}
class _SetEditingTodo extends AppEvent {
  const _SetEditingTodo(this.todo, this.isEditOrAdd);
  final Todo? todo;
  final bool isEditOrAdd;
}

class _ClearEditingTodo extends AppEvent{
  const _ClearEditingTodo();
}
