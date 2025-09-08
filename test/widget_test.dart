import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_provider_app/main.dart';

void main() {
  testWidgets('AppBar title shows correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    // Verify the AppBar title
    expect(find.text('To-Do App'), findsOneWidget);
  });

  testWidgets('Add task works correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    // Tap the FAB to open dialog
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Enter title & description
    await tester.enterText(find.byType(TextField).at(0), 'Test Task');
    await tester.enterText(find.byType(TextField).at(1), 'This is a test');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // Verify new task is displayed
    expect(find.text('Test Task'), findsOneWidget);
    expect(find.text('This is a test'), findsOneWidget);
  });
}
