import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tareasuni/models/task.dart';

void main() {
  test('serializa y reconstruye una tarea desde datos Firestore', () {
    final date = DateTime.utc(2026, 11, 19);
    final original = Task(
      id: 'task-1',
      title: '  Entregar proyecto  ',
      description: ' Flutter ',
      isDone: true,
      createdAt: date,
    );

    final restored = Task.fromMap(original.id, original.toMap());

    expect(restored.id, 'task-1');
    expect(restored.title, 'Entregar proyecto');
    expect(restored.description, 'Flutter');
    expect(restored.isDone, isTrue);
    expect(restored.createdAt.toUtc(), date);
    expect(original.toMap()['createdAt'], isA<Timestamp>());
  });
}
