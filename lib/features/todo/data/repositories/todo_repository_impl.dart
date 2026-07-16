import '../../domain/entities/todo_entity.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_local_datasource.dart';
import '../models/todo_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource localDataSource;

  const TodoRepositoryImpl(this.localDataSource);

  @override
  Future<List<TodoEntity>> getTodos() async {
    final models = await localDataSource.getTodos();
    final todos = models.map((m) => m.toEntity()).toList();
    todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return todos;
  }

  @override
  Future<void> addTodo(TodoEntity todo) {
    return localDataSource.addTodo(TodoModel.fromEntity(todo));
  }

  @override
  Future<void> updateTodo(TodoEntity todo) {
    return localDataSource.updateTodo(TodoModel.fromEntity(todo));
  }

  @override
  Future<void> deleteTodo(String id) {
    return localDataSource.deleteTodo(id);
  }

  @override
  Future<void> toggleTodo(String id) async {
    final models = await localDataSource.getTodos();
    final target = models.where((m) => m.id == id).firstOrNull;
    if (target == null) return;
    final updated = target.copyWith(isCompleted: !target.isCompleted);
    await localDataSource.updateTodo(updated);
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
