import 'package:flutter_test/flutter_test.dart';
import 'package:todo_provider_app/models/task.dart';

void main() {
  test('Task toggles completion state', () {
    final task = Task(id: '1', title: 'Test', description: '');
    expect(task.isCompleted, false);

    task.toggleComplete();
    expect(task.isCompleted, true);

    task.toggleComplete();
    expect(task.isCompleted, false);
  });

  test('Task updates title and description', () {
    final task = Task(id: '1', title: 'Old Title', description: 'Old Desc');

    // Update
    task.title = 'New Title';
    task.description = 'New Desc';

    // Verify
    expect(task.title, 'New Title');
    expect(task.description, 'New Desc');
  });
}
