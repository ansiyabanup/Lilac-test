import 'package:flutter/material.dart';
import 'package:lilac_test/widgets/edit_task_widget.dart';
import 'package:lilac_test/widgets/task_tile_widget.dart';
import 'package:provider/provider.dart';

import '../provider/task_provider.dart';
import '../models/task_model.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final controller = TextEditingController();

  void showEditDialog(TaskModel task) {
    showDialog(
      context: context,
      builder: (_) => EditTaskDialog(task: task),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 110, 86, 6),
        title: const Text(
          "To-Do List",
          style: TextStyle(color: Color.fromARGB(255, 245, 243, 243)),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(0),
              child: Column(
                children: [
                  Container(
                    height: 80,
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 195, 199, 155),
                        borderRadius: BorderRadius.circular(0)),
                    child: Row(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      //Padding:(padding: EdgeInsets.symmetric(horizontal: 10)),
                      children: [
                        SizedBox(width: 13),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 7.0),
                            child: TextField(
                              controller: controller,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: "Enter new task",
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 22, 23, 24),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.add, color: Colors.white),
                            onPressed: () {
                              final text = controller.text.trim();

                              if (text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text("Task cannot be empty")),
                                );
                                return;
                              }

                              provider.addTask(text);
                              controller.clear();
                            },
                          ),
                        ),
                        SizedBox(width: 10),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text("Pending Tasks",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Divider(),

                  // Pending list
                  Expanded(
                    child: ListView(
                      children: provider.pendingTasks.map((task) {
                        return TaskTile(
                          task: task,
                          onEdit: () => showEditDialog(task),
                        );
                      }).toList(),
                    ),
                  ),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text("Completed",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),

                  const SizedBox(height: 5),
                  const Divider(),

                  Expanded(
                    child: ListView(
                      children: provider.completedTasks.map((task) {
                        return TaskTile(
                          task: task,
                          onEdit: () => showEditDialog(task),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          //bottom section
          Container(
            alignment: Alignment.topCenter,
            // margin: const EdgeInsets.only(top: 3),
            width: double.infinity,
            height: 130,
            padding: const EdgeInsets.only(top: 9, left: 10, right: 10),
            color: const Color.fromARGB(255, 195, 199, 155),
            // const Color.fromARGB(255, 110, 86, 6)
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                    onPressed: () {
                      Provider.of<TaskProvider>(context, listen: false)
                          .clearCompleted();
                    },
                    child: const Text("Clear Completed"),
                  ),
                ),

                const SizedBox(width: 10),

                // Delete
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 110, 86, 6),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text("Delete All Tasks?"),
                          content: const Text("This action cannot be undone."),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () {
                                Provider.of<TaskProvider>(context,
                                        listen: false)
                                    .deleteAll();
                                Navigator.pop(context);
                              },
                              child: const Text("Delete"),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text("Delete All",
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
//
