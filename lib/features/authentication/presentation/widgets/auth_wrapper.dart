import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/presentation/pages/home_page.dart';
import '../../../../core/presentation/pages/splash_page.dart';
import '../cubit/auth_cubit.dart';
import '../pages/login_page.dart';

/// Auth wrapper that handles routing based on authentication state
/// Follows Single Responsibility Principle - only handles auth-based routing
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return state.when(
          initial: () => const SplashPage(),
          loading: () => const SplashPage(),
          authenticated: (user) => const HomePage(),
          unauthenticated: () => const LoginPage(),
          error: (message) => const LoginPage(),
        );
      },
    );
  }
}
