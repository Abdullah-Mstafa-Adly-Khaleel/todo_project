import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../database/database_helper.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  bool _isLoading = false;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  int get completedCount => _tasks.where((t) => t.isCompleted).length;

  Future<void> fetchTasks() async {
    _isLoading = true;
    notifyListeners();

    _tasks = await DatabaseHelper.instance.getAllTasks();

    _isLoading = false;
    notifyListeners();
  }

  // ✅ الدالة الجديدة التي تحل المشكلة وتفصل الـ Context عن اللوجك
  Future<bool> saveOrCreateTask({
    int? existingId,
    required String rawTitle,
    required String rawTag,
    required TaskPriority priority,
    required DateTime startDate,
    required DateTime endDate,
    bool isCompleted = false,
  }) async {
    final title = rawTitle.trim();
    if (title.isEmpty) return false; // فحص الصحة (Validation)

    final tag = rawTag.trim().isNotEmpty ? rawTag.trim() : 'General';

    final taskToSave = Task(
      id: existingId,
      title: title,
      isCompleted: isCompleted,
      priority: priority,
      tag: tag,
      startDate: startDate,
      endDate: endDate,
    );

    if (existingId == null) {
      await DatabaseHelper.instance.insertTask(taskToSave);
    } else {
      await DatabaseHelper.instance.updateTask(taskToSave);
    }

    await fetchTasks();
    return true; // نرجع true لو العملية نجحت بدون استخدام أي Context هنا!
  }

  Future<void> addTask(Task task) async {
    await DatabaseHelper.instance.insertTask(task);
    await fetchTasks();
  }

  Future<void> updateTask(Task task) async {
    await DatabaseHelper.instance.updateTask(task);
    await fetchTasks();
  }

  Future<void> toggleTaskStatus(Task task) async {
    task.isCompleted = !task.isCompleted;
    await DatabaseHelper.instance.updateTask(task);
    await fetchTasks();
  }

  Future<void> deleteTask(int id) async {
    await DatabaseHelper.instance.deleteTask(id);
    await fetchTasks();
  }

  Future<void> clearCompleted() async {
    await DatabaseHelper.instance.clearCompletedTasks();
    await fetchTasks();
  }
}
