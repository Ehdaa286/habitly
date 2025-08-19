import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habitly_project_complete/core/routes/app_routes.dart';
import 'package:habitly_project_complete/features/auth/presentation/bloc/auth_bloc.dart';


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // This line is crucial, it tells the bloc to check auth status
    context.read<AuthBloc>().add(AuthCheckRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          // Navigates to the home page if the user is logged in
          Navigator.pushReplacementNamed(context, AppRoutes.home);
        } else if (state is AuthInitial || state is AuthFailure) {
          // Navigates to the login page if there is no user
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        }
      },
      child: const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}