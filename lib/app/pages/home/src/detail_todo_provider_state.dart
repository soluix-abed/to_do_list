
import 'package:flutter/material.dart';

import '../../../../core/src/models/todo.dart';

class DetailTodoProviderState extends ChangeNotifier{
  String title = '';
  String desc = '';
  DateTime? dueDate;
  TodoCategory? category;
  String? companyName;
  TodoPriority? priority;
  String? id;
  void prefillFields(Todo? todo) {
    if (todo != null) {
      title = todo.title;
      desc = todo.desc ?? '';
      companyName = todo.companyName ?? '';
      dueDate = todo.dueDate;
      category = todo.category;
      priority = todo.priority;
      id = todo.id;
    } else {
      title = '';
      desc = '';
      companyName = '';
      dueDate = null;
      category = null;
      priority = null;
    }
    // notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}