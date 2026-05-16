import 'package:go_router/go_router.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../services/storage_service.dart';
import '../services/service_locator.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/task_form_screen.dart';
import '../models/task.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) async {
      final token = await storageService.getAccessToken();
      final isLoggedIn = token != null && !JwtDecoder.isExpired(token);
      final isLoggingIn = state.matchedLocation == '/login';

      if (!isLoggedIn) {
        return isLoggingIn ? null : '/login';
      }

      if (isLoggingIn) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/task',
        builder: (context, state) {
          final task = state.extra as Task?;
          return TaskFormScreen(task: task);
        },
      ),
    ],
  );
}
