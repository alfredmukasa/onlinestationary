import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/auth/presentation/auth_provider.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/home/home_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/tools/tools_screen.dart';
import '../features/history/history_screen.dart';
import '../features/passport_photo/passport_photo_screen.dart';
import '../features/scan/doc_scanner_screen.dart';
import '../features/pdf/pdf_tools_screen.dart';
import '../features/converter/file_converter_screen.dart';

part 'router.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  final authState = ref.watch(authStateProvider);

  final router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isLoggedIn = authState.value != null;
      final isLoggingIn = state.uri.toString() == '/login';

      if (!isLoggedIn && !isLoggingIn) return '/login';
      if (isLoggedIn && isLoggingIn) return '/';

      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(path: '/tools', builder: (context, state) => const ToolsScreen()),
      GoRoute(
        path: '/history',
        builder: (context, state) => const HistoryScreen(),
      ),
      GoRoute(
        path: '/passport-photo',
        builder: (context, state) => const PassportPhotoScreen(),
      ),
      GoRoute(
        path: '/doc-scanner',
        builder: (context, state) => const DocScannerScreen(),
      ),
      GoRoute(
        path: '/pdf-tools',
        builder: (context, state) => const PdfToolsScreen(),
      ),
      GoRoute(
        path: '/file-converter',
        builder: (context, state) => const FileConverterScreen(),
      ),
    ],
  );
  return router;
}
