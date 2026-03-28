import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class StorageService {
  static const String _tasksKey = 'tasks_data';

  // Retrieve all tasks
  Future<List<Task>> getTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksJson = prefs.getString(_tasksKey);

    if (tasksJson == null) {
      return [];
    }

    final List<dynamic> decoded = json.decode(tasksJson);
    return decoded.map((item) => Task.fromJson(item)).toList();
  }

  // Save the entire tasks list
  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> encoded = tasks.map((t) => t.toJson()).toList();
    await prefs.setString(_tasksKey, json.encode(encoded));
  }

  // Delete a specific task
  Future<void> deleteTask(String id) async {
    final tasks = await getTasks();
    tasks.removeWhere((t) => t.id == id);
    await saveTasks(tasks);
  }
}
