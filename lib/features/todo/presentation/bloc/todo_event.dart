part of 'todo_bloc.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class LoadTodos extends TodoEvent {
  const LoadTodos();
}

class AddTodoRequested extends TodoEvent {
  final String title;
  final String description;
  final TodoPriority priority;

  const AddTodoRequested({
    required this.title,
    this.description = '',
    this.priority = TodoPriority.medium,
  });

  @override
  List<Object?> get props => [title, description, priority];
}

class UpdateTodoRequested extends TodoEvent {
  final TodoEntity todo;

  const UpdateTodoRequested(this.todo);

  @override
  List<Object?> get props => [todo];
}

class DeleteTodoRequested extends TodoEvent {
  final String id;

  const DeleteTodoRequested(this.id);

  @override
  List<Object?> get props => [id];
}

class ToggleTodoRequested extends TodoEvent {
  final String id;

  const ToggleTodoRequested(this.id);

  @override
  List<Object?> get props => [id];
}
