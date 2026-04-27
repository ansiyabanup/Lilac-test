import 'package:flutter/material.dart';
import 'package:lilac_test/models/task_model.dart';
import 'package:provider/provider.dart';
import '../provider/task_provider.dart';

class EditTaskDialog extends StatelessWidget {
  final TaskModel task;

  const EditTaskDialog({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: task.title);

    return AlertDialog(
      title: const Text("Edit Task"),
      content: TextField(
        controller: controller,
        autofocus: true,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        TextButton(
          onPressed: () {
            Provider.of<TaskProvider>(context, listen: false)
                .editTask(task, controller.text);

            Navigator.pop(context);
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}
