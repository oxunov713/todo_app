import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/app_theme.dart';
import 'features/todo/data/datasources/todo_local_datasource.dart';
import 'features/todo/data/models/todo_model.dart';
import 'features/todo/data/models/todo_model_adapter.dart';
import 'features/todo/data/repositories/todo_repository_impl.dart';
import 'features/todo/domain/usecases/add_todo.dart';
import 'features/todo/domain/usecases/delete_todo.dart';
import 'features/todo/domain/usecases/get_todos.dart';
import 'features/todo/domain/usecases/toggle_todo.dart';
import 'features/todo/domain/usecases/update_todo.dart';
import 'features/todo/presentation/bloc/todo_bloc.dart';
import 'features/todo/presentation/pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(TodoModelAdapter());
  final box = await Hive.openBox<TodoModel>(TodoLocalDataSourceImpl.boxName);

  final localDataSource = TodoLocalDataSourceImpl(box);
  final repository = TodoRepositoryImpl(localDataSource);

  final todoBloc = TodoBloc(
    getTodos: GetTodos(repository),
    addTodo: AddTodo(repository),
    updateTodo: UpdateTodo(repository),
    deleteTodo: DeleteTodo(repository),
    toggleTodo: ToggleTodo(repository),
  )..add(const LoadTodos());

  runApp(TodoApp(todoBloc: todoBloc));
}

class TodoApp extends StatelessWidget {
  final TodoBloc todoBloc;

  const TodoApp({super.key, required this.todoBloc});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: todoBloc,
      child: MaterialApp(
        title: 'Todo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const HomePage(),
      ),
    );
  }
}
