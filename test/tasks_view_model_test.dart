import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/core/task_failure.dart';
import 'package:taskflow/features/tasks/presentation/tasks_view_model.dart';

import 'fake_task_repository.dart';

void main() {
  test('la lista queda vacía cuando no hay tareas', () async {
    final model = TasksViewModel(FakeTaskRepository([]));

    await model.loadTasks();

    expect(model.isEmpty, isTrue);
    expect(model.errorMessage, isNull);
  });

  test('el ViewModel muestra el mensaje cuando falla la carga', () async {
    final model = TasksViewModel(
      FakeTaskRepository(
        [],
        getTasksFailure: const TaskFailure('Revisa tu conexión a internet.'),
      ),
    );

    await model.loadTasks();

    expect(model.errorMessage, 'Revisa tu conexión a internet.');
    expect(model.isLoading, isFalse);
  });
}
