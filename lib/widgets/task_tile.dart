// lib/widgets/task_tile.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  const TaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);
    final textStyle = task.isCompleted
        ? const TextStyle(
            decoration: TextDecoration.lineThrough,
            color: Colors.grey,
            fontStyle: FontStyle.italic,
          )
        : const TextStyle();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: ListTile(
        title: Text(task.title, style: textStyle),
        subtitle: task.description.isNotEmpty
            ? Text(task.description, style: textStyle)
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Switch(
              value: task.isCompleted,
              activeColor: Colors.green,
              onChanged: (_) => provider.toggleTask(task.id),
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.indigo),
              onPressed: () => _showEditTaskDialog(context, provider, task),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => provider.deleteTask(task.id),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditTaskDialog(BuildContext context, TaskProvider provider, Task task) {
  final titleController = TextEditingController(text: task.title);
  final descController = TextEditingController(text: task.description);

  final isDark = Theme.of(context).brightness == Brightness.dark;
  final textColor = isDark ? Colors.white : Colors.black;

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(
        "Edit Task",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            cursorColor: textColor,
            style: TextStyle(color: textColor),
            decoration: InputDecoration(
              labelText: "Title",
              labelStyle: TextStyle(color: textColor),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: descController,
            cursorColor: textColor,
            style: TextStyle(color: textColor),
            decoration: InputDecoration(
              labelText: "Description",
              labelStyle: TextStyle(color: textColor),
              border: const OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel", style: TextStyle(color: textColor)),
        ),
        FilledButton(
          onPressed: () {
            provider.editTask(
              task.id,
              titleController.text,
              descController.text,
            );
            Navigator.pop(context);
          },
          child: const Text("Save"),
        ),
      ],
    ),
  );
}

}
