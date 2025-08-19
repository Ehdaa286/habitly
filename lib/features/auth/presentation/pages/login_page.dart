// in features/auth/presentation/pages/login_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habitly_project_complete/common/widgets/input_field.dart';
import 'package:habitly_project_complete/common/widgets/primary_button.dart';
import 'package:habitly_project_complete/core/constants/app_strings.dart';
import 'package:habitly_project_complete/core/utils/validators.dart';
import 'package:habitly_project_complete/core/routes/app_routes.dart'; 
import '../bloc/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  // أزل الـ require هنا
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Habitly - Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              Navigator.pushReplacementNamed(context, AppRoutes.home);
            }
            if (state is AuthFailure) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            final loading = state is AuthLoading;
            return Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  inputField(
                    controller: _email,
                    label: AppStrings.email,
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 12),
                  inputField(
                    controller: _password,
                    label: AppStrings.password,
                    obscure: true,
                    validator: Validators.password,
                  ),
                  const SizedBox(height: 20),
                  // In your login page
                    primaryButton(
                      label: loading ? 'Loading...' : AppStrings.login,
                      onPressed: loading
                          ? () {} // Pass an empty function
                          : () {
                              if (_formKey.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                  AuthLoginRequested(
                                    _email.text.trim(),
                                    _password.text,
                                  ),
                                );
                              }
                            },
                    ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.signup);
                    },
                    child: const Text(
                      "Don’t have an account? Sign Up",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}