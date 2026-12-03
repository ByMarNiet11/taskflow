import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/features/tasks/presentation/task_form_screen.dart';

void main() {
  testWidgets('se muestra la pantalla Nueva tarea', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TaskFormScreen()));

    expect(find.text('Nueva tarea'), findsOneWidget);
    expect(find.text('Guardar'), findsOneWidget);
  });
}
