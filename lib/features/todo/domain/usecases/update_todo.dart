import '../../../../core/usecases/usecase.dart';
import '../entities/todo_entity.dart';
import '../repositories/todo_repository.dart';

class UpdateTodo implements UseCase<void, TodoEntity> {
  final TodoRepository repository;

  const UpdateTodo(this.repository);

  @override
  Future<void> call(TodoEntity params) {
    return repository.updateTodo(params);
  }
}
