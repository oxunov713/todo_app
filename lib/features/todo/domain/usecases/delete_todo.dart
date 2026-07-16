import '../../../../core/usecases/usecase.dart';
import '../repositories/todo_repository.dart';

class DeleteTodo implements UseCase<void, String> {
  final TodoRepository repository;

  const DeleteTodo(this.repository);

  @override
  Future<void> call(String params) {
    return repository.deleteTodo(params);
  }
}
