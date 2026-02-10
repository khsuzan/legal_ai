import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

// Placeholder imports for pages - will create these next
import '../../features/splash/presentation/splash_page.dart';
import '../../features/chat/presentation/chat_page.dart';
import '../../features/subscription/presentation/subscription_page.dart';
import '../../features/profile/presentation/profile_page.dart';
import '../../features/terms/presentation/terms_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/chat', builder: (context, state) => const ChatPage()),
      GoRoute(
        path: '/subscription',
        builder: (context, state) => const SubscriptionPage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(path: '/terms', builder: (context, state) => const TermsPage()),
    ],
  );
}
