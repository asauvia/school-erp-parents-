import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/bloc/auth_cubit.dart';
import 'route_paths.dart';

class RouteGuards {
  static String? authRedirect(BuildContext context, GoRouterState state) {
    final authState = context.read<AuthCubit>().state;
    final isLoggingIn = state.matchedLocation == RoutePaths.login;
    final isForgotPassword = state.matchedLocation == RoutePaths.forgotPassword;
    final isSplash = state.matchedLocation == RoutePaths.splash;
    final isPrivacyPolicy = state.matchedLocation == RoutePaths.privacyPolicy;

    if (authState is Unauthenticated) {
      if (isLoggingIn || isForgotPassword || isSplash || isPrivacyPolicy) {
        return null;
      }
      return RoutePaths.login;
    }

    if (authState is Authenticated) {
      if (isLoggingIn || isSplash) {
        return RoutePaths.dashboard;
      }
    }

    return null;
  }
}
