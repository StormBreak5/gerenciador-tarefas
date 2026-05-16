import 'api_client.dart';
import '../models/task.dart';

class TaskService {
  final ApiClient apiClient;

  TaskService({required this.apiClient});

  Future<List<Task>> getTasks() async {
    final response = await apiClient.dio.get('/tasks');
    return (response.data as List).map((json) => Task.fromJson(json)).toList();
  }

  Future<Task> createTask(Task task) async {
    final response = await apiClient.dio.post('/tasks', data: task.toJson());
    return Task.fromJson(response.data);
  }

  Future<Task> updateTask(Task task) async {
    final response = await apiClient.dio.put('/tasks/${task.id}', data: task.toJson());
    return Task.fromJson(response.data);
  }

  Future<void> deleteTask(String id) async {
    await apiClient.dio.delete('/tasks/$id');
  }
}
