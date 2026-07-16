import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../domain/entities/todo_entity.dart';
import '../bloc/todo_bloc.dart';
import '../widgets/add_edit_todo_sheet.dart';
import '../widgets/empty_state.dart';
import '../widgets/todo_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _openAddSheet(BuildContext context, {TodoEntity? todo}) async {
    final bloc = context.read<TodoBloc>();
    final result = await showModalBottomSheet<
        ({String title, String description, TodoPriority priority})>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddEditTodoSheet(initial: todo),
    );

    if (result == null) return;

    if (todo == null) {
      bloc.add(AddTodoRequested(
        title: result.title,
        description: result.description,
        priority: result.priority,
      ));
    } else {
      bloc.add(UpdateTodoRequested(todo.copyWith(
        title: result.title,
        description: result.description,
        priority: result.priority,
      )));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vazifalar', style: AppTextStyles.title),
        toolbarHeight: 68,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddSheet(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.add_rounded, size: 26),
      ),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state is TodoLoading || state is TodoInitial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is TodoError) {
            return Center(
              child: Text(state.message, style: AppTextStyles.body),
            );
          }
          final loaded = state as TodoLoaded;
          if (loaded.todos.isEmpty) {
            return const EmptyState();
          }

          final bloc = context.read<TodoBloc>();

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            children: [
              if (loaded.active.isNotEmpty) ...[
                _SectionHeader(
                    label: 'Faol', count: loaded.active.length),
                ...loaded.active.map((todo) => TodoTile(
                      todo: todo,
                      onToggle: () =>
                          bloc.add(ToggleTodoRequested(todo.id)),
                      onTap: () => _openAddSheet(context, todo: todo),
                      onDelete: () =>
                          bloc.add(DeleteTodoRequested(todo.id)),
                    )),
              ],
              if (loaded.completed.isNotEmpty) ...[
                const SizedBox(height: 12),
                _SectionHeader(
                    label: 'Bajarilgan', count: loaded.completed.length),
                ...loaded.completed.map((todo) => TodoTile(
                      todo: todo,
                      onToggle: () =>
                          bloc.add(ToggleTodoRequested(todo.id)),
                      onTap: () => _openAddSheet(context, todo: todo),
                      onDelete: () =>
                          bloc.add(DeleteTodoRequested(todo.id)),
                    )),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final int count;

  const _SectionHeader({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Row(
        children: [
          Text(label.toUpperCase(), style: AppTextStyles.sectionTitle),
          const SizedBox(width: 6),
          Text('$count', style: AppTextStyles.sectionTitle),
        ],
      ),
    );
  }
}
