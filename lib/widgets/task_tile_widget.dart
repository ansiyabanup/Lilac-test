import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../provider/task_provider.dart';

class TaskTile extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onEdit;

  const TaskTile({
    super.key,
    required this.task,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final isDone = task.isCompleted;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          ListTile(
            leading: GestureDetector(
              onTap: () {
                Provider.of<TaskProvider>(context, listen: false)
                    .toggleTask(task);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: isDone ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: isDone ? null : BorderRadius.circular(6),
                  border: Border.all(
                    color: isDone ? Colors.green : Colors.grey,
                    width: 2,
                  ),
                  color: isDone ? Colors.green : Colors.transparent,
                ),
                child: isDone
                    ? const Icon(
                        Icons.check,
                        size: 16,
                        color: Colors.white,
                      )
                    : null,
              ),
            ),
            title: Text(
              task.title,
              style: TextStyle(
                decoration: isDone ? TextDecoration.lineThrough : null,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit,
                      color: Color.fromARGB(255, 79, 82, 85)),
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: const Icon(Icons.delete,
                      color: Color.fromARGB(255, 128, 39, 33)),
                  onPressed: () {
                    Provider.of<TaskProvider>(context, listen: false)
                        .deleteTask(task);
                  },
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: Theme.of(context).dividerColor,
          ),
        ],
      ),
    );
  }
}
