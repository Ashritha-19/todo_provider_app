import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:todo_provider_app/providers/task_provider.dart';
import 'package:todo_provider_app/widgets/task_tile.dart';
import 'package:todo_provider_app/models/task.dart';

void main() {
  Widget makeList(List<Task> tasks) {
    final provider = TaskProvider();
    for (final t in tasks) {
      provider.addTask(t.title, t.description);
    }
    return ChangeNotifierProvider<TaskProvider>.value(
      value: provider,
      child: MaterialApp(
        home: Scaffold(
          body: Consumer<TaskProvider>(
            builder: (_, p, __) => ListView.builder(
              itemCount: p.tasks.length,
              itemBuilder: (_, i) => TaskTile(task: p.tasks[i]),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('Task list displays items', (tester) async {
    final tasks = [
      Task(id: '1', title: 'Buy milk', description: '2L whole milk'),
      Task(id: '2', title: 'Read book', description: '30 minutes'),
    ];
    await tester.pumpWidget(makeList(tasks));
    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('Read book'), findsOneWidget);
  });
}