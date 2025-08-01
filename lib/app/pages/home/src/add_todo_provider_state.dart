

import 'package:flutter/cupertino.dart';
import 'package:to_do_list/core/src/models/todo.dart';

class AddTodoProviderState extends ChangeNotifier{
  late final formKey = GlobalKey<FormState>();
  late final titleController = TextEditingController();
  late final descController = TextEditingController();
  late final companyController = TextEditingController();
  String title = '';
  String desc = '';
  DateTime? dueDate;
  TodoCategory? category;
  String? companyName;
  TodoPriority? priority;
  String? id;
  void setTitle(String val) {
    title = val;
    notifyListeners();
  }

  void setDesc(String val) {
    desc = val;
    notifyListeners();
  }

  void setDueDate(DateTime val) {
    dueDate = val;
    notifyListeners();
  }

  void setCategory(TodoCategory? val) {
    if(category == TodoCategory.work && val != TodoCategory.work){
      print("masuk kesini ya");
      companyName = '';
      companyController.clear();
    }
    category = val;
    print("luar if ${dueDate}");
    notifyListeners();
  }

  void setPriority(TodoPriority? val) {
    priority = val;
    notifyListeners();
  }
  void setCompanyName(String val) {
    companyName = val;
    notifyListeners();
  }

  void disposeControllers() {
    titleController.dispose();
    descController.dispose();
    companyController.dispose();
  }
  void prefillFields(Todo? todo) {
    if (todo != null) {
      titleController.text = todo.title;
      descController.text = todo.desc ?? '';
      companyController.text = todo.companyName ?? '';
      dueDate = todo.dueDate;
      category = todo.category;
      priority = todo.priority;
      id = todo.id;
    } else {
      titleController.clear();
      descController.clear();
      companyController.clear();
      dueDate = null;
      category = null;
      priority = null;
    }
    // notifyListeners();
  }

  @override
  void dispose() {
    disposeControllers();
    super.dispose();
  }
}

enum Category {
  work,
  personal,
  study,
}
