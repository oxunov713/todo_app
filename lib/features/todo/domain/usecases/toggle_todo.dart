import '../../../../core/usecases/usecase.dart';
import '../repositories/todo_repository.dart';

class ToggleTodo implements UseCase<void, String> {
  final TodoRepository repository;

  const ToggleTodo(this.repository);

  @override
  Future<void> call(String params) {
    return repository.toggleTodo(params);
  }
}
