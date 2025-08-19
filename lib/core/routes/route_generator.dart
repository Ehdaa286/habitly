// in core/routes/route_generator.dart

import 'package:flutter/material.dart';
import 'package:habitly_project_complete/core/routes/app_router.dart';
import 'package:habitly_project_complete/features/home/presentation/pages/home_page.dart';
import 'package:habitly_project_complete/presentation/pages/splash_page.dart';
import 'package:habitly_project_complete/features/auth/data/repositories/auth_repository_interface.dart';
import 'package:habitly_project_complete/features/habit/data/habit_repository.dart';

import 'app_routes.dart';

// Pages
import 'package:habitly_project_complete/features/auth/presentation/pages/login_page.dart';
import 'package:habitly_project_complete/features/auth/presentation/pages/signup_page.dart';
import 'package:habitly_project_complete/presentation/pages/add_habit_page.dart';

import 'package:habitly_project_complete/presentation/pages/profile_page.dart'
    as profile;

class RouteGenerator {
  static Route<dynamic> generateRoute(
    RouteSettings settings,
    IAuthRepository authRepository,
    HabitRepository habitRepository,
  ) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());

      case AppRoutes.login:
        // AuthBloc موجود بالفعل في MultiBlocProvider بـ main.dart
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case AppRoutes.signup:
        // AuthBloc موجود بالفعل في MultiBlocProvider بـ main.dart
        return MaterialPageRoute(builder: (_) => const SignUpPage());

      case AppRoutes.home:
        // HabitBloc موجود بالفعل في MultiBlocProvider بـ main.dart
        return MaterialPageRoute(builder: (_) => const HomePage());

      case AppRoutes.addHabit:
        return MaterialPageRoute(builder: (_) => const AddHabitPage());

      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const profile.ProfilePage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text("Error")),
            body: Center(
              child: Text('Route not found: ${settings.name}'),
            ),
          ),
        );
    }
  }
}
