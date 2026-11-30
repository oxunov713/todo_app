# Todo App

A small todo list I used to practise Clean Architecture on a feature that's easy to reason about. The feature is split into data, domain and presentation, and every action is its own use case.

## What's inside

- Add, edit, delete and complete todos
- Stored locally with Hive
- One BLoC for the screen, use cases for each action: `GetTodos`, `AddTodo`, `UpdateTodo`, `ToggleTodo`, `DeleteTodo`

```
lib/
  core/              constants, theme, base use case
  features/todo/
    data/            Hive data source, models, repository implementation
    domain/          entities, repository contract, use cases
    presentation/    bloc, pages, widgets
```

## Running

```bash
flutter pub get
flutter run
```

The bigger version of this idea, with folders and a kanban board, is [todo_2025](https://github.com/oxunov713/todo_2025).
