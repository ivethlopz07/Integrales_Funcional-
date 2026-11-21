import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tareasuni/models/task.dart';
import 'package:tareasuni/repositories/task_repository.dart';
import 'package:tareasuni/screens/tasks_screen.dart';

class FakeTaskRepository implements TaskRepository {
  final _controller = StreamController<List<Task>>.broadcast();
  final List<Task> tasks = [];
  int _nextId = 1;

  void emit() => _controller.add(List.unmodifiable(tasks));

  @override
  Stream<List<Task>> watchTasks() async* {
    yield List.unmodifiable(tasks);
    yield* _controller.stream;
  }

  @override
  Future<void> saveTask(Task task) async {
    final index = tasks.indexWhere((item) => item.id == task.id);
    final saved = Task(
      id: task.id.isEmpty ? '${_nextId++}' : task.id,
      title: task.title,
      description: task.description,
      isDone: task.isDone,
      createdAt: task.createdAt,
    );
    if (index < 0) {
      tasks.add(saved);
    } else {
      tasks[index] = saved;
    }
    emit();
  }

  @override
  Future<void> deleteTask(String id) async {
    tasks.removeWhere((task) => task.id == id);
    emit();
  }

  Future<void> dispose() => _controller.close();
}

void main() {
  testWidgets('crea una tarea y la muestra en la lista', (tester) async {
    final repository = FakeTaskRepository();
    addTearDown(repository.dispose);
    repository.emit();

    await tester.pumpWidget(MaterialApp(
      home: TasksScreen(
        userEmail: 'alumno@uni.edu',
        repository: repository,
        onLogout: () async {},
      ),
    ));
    await tester.pump();

    expect(find.text('Aún no tienes tareas.'), findsOneWidget);
    await tester.tap(find.byKey(const Key('addTaskButton')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('taskTitleField')), 'Estudiar');
    await tester.enterText(
        find.byKey(const Key('taskDescriptionField')), 'Repasar Flutter');
    await tester.tap(find.byKey(const Key('saveTaskButton')));
    await tester.pumpAndSettle();

    expect(find.text('Estudiar'), findsOneWidget);
    expect(find.text('Repasar Flutter'), findsOneWidget);
    expect(repository.tasks, hasLength(1));
  });

  testWidgets('no guarda una tarea sin título', (tester) async {
    final repository = FakeTaskRepository();
    addTearDown(repository.dispose);
    repository.emit();
    await tester.pumpWidget(MaterialApp(
      home: TasksScreen(
        userEmail: 'alumno@uni.edu',
        repository: repository,
        onLogout: () async {},
      ),
    ));
    await tester.pump();
    await tester.tap(find.byKey(const Key('addTaskButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('saveTaskButton')));
    await tester.pumpAndSettle();

    expect(find.text('El título es obligatorio'), findsOneWidget);
    expect(repository.tasks, isEmpty);
  });

  testWidgets('edita una tarea existente y conserva su descripción',
      (tester) async {
    final repository = FakeTaskRepository()
      ..tasks.add(Task(id: '1', title: 'Título anterior', description: 'Notas'));
    addTearDown(repository.dispose);
    repository.emit();

    await tester.pumpWidget(MaterialApp(
      home: TasksScreen(
        userEmail: 'alumno@uni.edu',
        repository: repository,
        onLogout: () async {},
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Editar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('taskTitleField')), 'Título nuevo');
    await tester.tap(find.byKey(const Key('saveTaskButton')));
    await tester.pumpAndSettle();

    expect(find.text('Título nuevo'), findsOneWidget);
    expect(repository.tasks.single.description, 'Notas');
  });

  testWidgets('completa y elimina una tarea', (tester) async {
    final repository = FakeTaskRepository()
      ..tasks.add(Task(id: '1', title: 'Entregar tarea'));
    addTearDown(repository.dispose);

    await tester.pumpWidget(MaterialApp(
      home: TasksScreen(
        userEmail: 'alumno@uni.edu',
        repository: repository,
        onLogout: () async {},
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(repository.tasks.single.isDone, isTrue);

    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();
    expect(repository.tasks, isEmpty);
    expect(find.text('Aún no tienes tareas.'), findsOneWidget);
  });

  testWidgets('ejecuta el cierre de sesión al pulsar salir', (tester) async {
    var didLogout = false;
    final repository = FakeTaskRepository();
    addTearDown(repository.dispose);
    repository.emit();

    await tester.pumpWidget(MaterialApp(
      home: TasksScreen(
        userEmail: 'alumno@uni.edu',
        repository: repository,
        onLogout: () async {
          didLogout = true;
        },
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Cerrar sesión'));
    await tester.pumpAndSettle();

    expect(didLogout, isTrue);
  });
}
