import 'package:equatable/equatable.dart';

enum TodoPriority { low, medium, high }

class TodoEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;
  final TodoPriority priority;

  const TodoEntity({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    required this.createdAt,
    this.priority = TodoPriority.medium,
  });

  TodoEntity copyWith({
    String? title,
    String? description,
    bool? isCompleted,
    TodoPriority? priority,
  }) {
    return TodoEntity(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
      priority: priority ?? this.priority,
    );
  }

  @override
  List<Object?> get props =>
      [id, title, description, isCompleted, createdAt, priority];
}
