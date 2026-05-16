import 'storage_service.dart';
import '../api/api_client.dart';
import '../api/auth_service.dart';
import '../api/task_service.dart';

final storageService = StorageService();
final apiClient = ApiClient(storageService: storageService);
final authService = AuthService(apiClient: apiClient);
final taskService = TaskService(apiClient: apiClient);
