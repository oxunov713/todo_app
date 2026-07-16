import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/todo_entity.dart';
import '../../domain/usecases/add_todo.dart';
import '../../domain/usecases/delete_todo.dart';
import '../../domain/usecases/get_todos.dart';
import '../../domain/usecases/toggle_todo.dart';
import '../../domain/usecases/update_todo.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodos getTodos;
  final AddTodo addTodo;
  final UpdateTodo updateTodo;
  final DeleteTodo deleteTodo;
  final ToggleTodo toggleTodo;

  final _uuid = const Uuid();

  TodoBloc({
    required this.getTodos,
    required this.addTodo,
    required this.updateTodo,
    required this.deleteTodo,
    required this.toggleTodo,
  }) : super(const TodoInitial()) {
    on<LoadTodos>(_onLoadTodos);
    on<AddTodoRequested>(_onAddTodo);
    on<UpdateTodoRequested>(_onUpdateTodo);
    on<DeleteTodoRequested>(_onDeleteTodo);
    on<ToggleTodoRequested>(_onToggleTodo);
  }

  Future<void> _onLoadTodos(LoadTodos event, Emitter<TodoState> emit) async {
    emit(const TodoLoading());
    try {
      final todos = await getTodos(const NoParams());
      emit(TodoLoaded(todos));
    } catch (e) {
      emit(TodoError('Vazifalarni yuklab bo\'lmadi'));
    }
  }

  Future<void> _onAddTodo(
      AddTodoRequested event, Emitter<TodoState> emit) async {
    final todo = TodoEntity(
      id: _uuid.v4(),
      title: event.title.trim(),
      description: event.description.trim(),
      createdAt: DateTime.now(),
      priority: event.priority,
    );
    await addTodo(todo);
    await _refresh(emit);
  }

  Future<void> _onUpdateTodo(
      UpdateTodoRequested event, Emitter<TodoState> emit) async {
    await updateTodo(event.todo);
    await _refresh(emit);
  }

  Future<void> _onDeleteTodo(
      DeleteTodoRequested event, Emitter<TodoState> emit) async {
    await deleteTodo(event.id);
    await _refresh(emit);
  }

  Future<void> _onToggleTodo(
      ToggleTodoRequested event, Emitter<TodoState> emit) async {
    await toggleTodo(event.id);
    await _refresh(emit);
  }

  Future<void> _refresh(Emitter<TodoState> emit) async {
    try {
      final todos = await getTodos(const NoParams());
      emit(TodoLoaded(todos));
    } catch (e) {
      emit(TodoError('Nimadir xato ketdi'));
    }
  }
}
