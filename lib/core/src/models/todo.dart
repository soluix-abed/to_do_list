class Todo {
  final String id;
  final String title;
  final String? desc;
  final DateTime dueDate;
  final TodoCategory category;
  final String? companyName;
  final TodoPriority priority;
  final bool status;
  Todo({
    required this.id,
    required this.title,
    this.desc,
    required this.dueDate,
    required this.category,
    this.companyName,
    required this.priority,
    this.status = false,
  });
  Todo copyWith({
    String? title,
    TodoCategory? category,
    String? companyName,
    String? desc,
    TodoPriority? priority,
    bool? status,
    DateTime? dueDate,
  }){
    return Todo(
      id: id,
      title: title ?? this.title,
      dueDate: dueDate?? this.dueDate,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      companyName: companyName ?? this.companyName,
      desc: desc ?? this.desc
    );
  }
}

enum TodoCategory { work, personal, school }
enum TodoPriority { high, medium, low }