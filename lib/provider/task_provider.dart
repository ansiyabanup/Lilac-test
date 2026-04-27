import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lilac_test/models/task_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

// class TaskProvider extends ChangeNotifier {
//   final List<String> _tasks = [];

//   // List<String> get tasks => _tasks;

//   void addtask(String task) {
//     _tasks.add(task);
//     notifyListeners();
//   }

//   void removeTasks() {
//     _tasks.clear();
//     notifyListeners();
//   }
//cmpltd

// import 'package:flutter/material.dart';
// import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<TaskModel> _tasks = [];

  List<TaskModel> get pendingTasks =>
      _tasks.where((task) => !task.isCompleted).toList();

  List<TaskModel> get completedTasks =>
      _tasks.where((task) => task.isCompleted).toList();

  void addTask(String title) {
    if (title.trim().isEmpty) return;
    _tasks.add(TaskModel(title: title));
    saveTasks();
    notifyListeners();
  }

  void toggleTask(TaskModel task) {
    task.isCompleted = !task.isCompleted;
    saveTasks();
    notifyListeners();
  }

  void deleteTask(TaskModel task) {
    _tasks.remove(task);
    saveTasks();
    notifyListeners();
  }

  void editTask(TaskModel task, String newTitle) {
    task.title = newTitle;
    saveTasks();
    notifyListeners();
  }

  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> taskList =
        _tasks.map((task) => jsonEncode(task.toJson())).toList();

    await prefs.setStringList("tasks", taskList);
  }

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String>? taskList = prefs.getStringList("tasks");

    if (taskList != null) {
      _tasks.clear();

      _tasks.addAll(
        taskList.map((e) => TaskModel.fromJson(jsonDecode(e))).toList(),
      );

      notifyListeners();
    }
  }

  void clearCompleted() {
    _tasks.removeWhere((task) => task.isCompleted);
    saveTasks();
    notifyListeners();
  }

  void deleteAll() {
    _tasks.clear();
    saveTasks();
    notifyListeners();
  }
}
