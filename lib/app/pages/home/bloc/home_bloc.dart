// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:to_do_list/core/src/bloc/bloc_extension.dart';
// import '../../../../core/src/bloc/bases/bloc_state.dart';
// import '../../../../core/src/models/todo.dart';
// part 'home_bloc_state.dart';
// part 'home_event.dart';
// class HomeBloc extends DisposingBloc<HomeEvent, HomeBlocState>{
//
//   HomeBloc(): super(
//     HomeBlocState._(
//       todos: [
//         Todo(
//           id: "0",
//           title: "Complete onboarding screens",
//           desc: "Create UI and link with onboarding logic",
//           dueDate: DateTime(2025, 8, 2),
//           category: TodoCategory.work,
//           companyName: "ToDo Inc",
//           priority: TodoPriority.high,
//           status: false,
//         ),
//         Todo(
//           id: "1",
//           title: "Buy groceries",
//           desc: null,
//           dueDate: DateTime(2025, 8, 3),
//           category: TodoCategory.personal,
//           companyName: null,
//           priority: TodoPriority.medium,
//           status: true,
//         ),
//         Todo(
//           id: "2",
//           title: "Go jogging",
//           desc: "Jog for 30 minutes",
//           dueDate: DateTime(2025, 8, 4),
//           category: TodoCategory.school,
//           companyName: null,
//           priority: TodoPriority.low,
//           status: false,
//         ),
//       ],
//     ),
//
//   ){
//     on<_SetSelectedIndex>(_onSetSelectedIndex);
//     on<_DeleteSelectedIndex>(_onDeleteSelecetedIndex);
//     on<_UpdateSelectedIndex>(_onUpdateSelectedIndex);
//   }
//
//   void _onSetSelectedIndex(_SetSelectedIndex event,
//   Emitter<HomeBlocState> emit){
//     emit(state._copyWith(
//       selectedTabIndex: event.selectedIndex
//     ));
//   }
//   void _onDeleteSelecetedIndex(_DeleteSelectedIndex event, Emitter<HomeBlocState> emit){
//     if(event.selectedIndex >=0 && event.selectedIndex < state.todos!.length){
//       final deleteTodos = List<Todo>.from(state.todos!)..removeAt(event.selectedIndex);
//       emit(state._copyWith(todos: deleteTodos));
//     }
//   }
//   void _onUpdateSelectedIndex(_UpdateSelectedIndex event, Emitter<HomeBlocState> emit){
//     final todo = state.todos;
//     if(todo != null){
//       final updatedTodos = List<Todo>.from(todo);
//       final oldTodo = updatedTodos[event.selectedIndex];
//       final updatedTodo = oldTodo.copyWith(status: true);
//       updatedTodos[event.selectedIndex] = updatedTodo;
//       emit(state._copyWith(todos: updatedTodos));
//     }
//   }
// }