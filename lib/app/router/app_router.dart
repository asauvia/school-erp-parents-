import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Route Paths & Guards
import 'route_paths.dart';
import 'route_guards.dart';
import '../../core/widgets/web_responsive_shell.dart';

// Pages
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/legal/presentation/pages/privacy_policy_page.dart';
import '../../features/dashboard/presentation/pages/parent_dashboard_page.dart';
import '../../features/attendance/presentation/pages/attendance_page.dart';
import '../../features/homework/presentation/pages/homework_page.dart';
import '../../features/exams/presentation/pages/exams_page.dart';
import '../../features/marks/presentation/pages/marks_page.dart';
import '../../features/fees/presentation/pages/fees_page.dart';
import '../../features/notices/presentation/pages/notices_page.dart';
import '../../features/leave/presentation/pages/leave_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/chatbot/presentation/pages/chatbot_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RoutePaths.splash,
  redirect: RouteGuards.authRedirect,
  routes: [
    GoRoute(
      path: RoutePaths.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: RoutePaths.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: RoutePaths.forgotPassword,
      builder: (context, state) => const ForgotPasswordPage(),
    ),
    GoRoute(
      path: RoutePaths.privacyPolicy,
      builder: (context, state) => const PrivacyPolicyPage(),
    ),
    ShellRoute(
      builder: (context, state, child) => WebResponsiveShell(child: child),
      routes: [
        GoRoute(
          path: RoutePaths.dashboard,
          builder: (context, state) => const ParentDashboardPage(),
        ),
        GoRoute(
          path: RoutePaths.attendance,
          builder: (context, state) => const AttendancePage(),
        ),
        GoRoute(
          path: RoutePaths.homework,
          builder: (context, state) => const HomeworkPage(),
        ),
        GoRoute(
          path: RoutePaths.exams,
          builder: (context, state) => const ExamsPage(),
        ),
        GoRoute(
          path: RoutePaths.marks,
          builder: (context, state) => const MarksPage(),
        ),
        GoRoute(
          path: RoutePaths.fees,
          builder: (context, state) => const FeesPage(),
        ),
        GoRoute(
          path: RoutePaths.notices,
          builder: (context, state) => const NoticesPage(),
        ),
        GoRoute(
          path: RoutePaths.leave,
          builder: (context, state) => const LeavePage(),
        ),
        GoRoute(
          path: RoutePaths.profile,
          builder: (context, state) => const ProfilePage(),
        ),
        GoRoute(
          path: RoutePaths.chatbot,
          builder: (context, state) => const ChatbotPage(),
        ),
      ],
    ),
  ],
);
