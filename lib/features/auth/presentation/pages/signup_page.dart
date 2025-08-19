import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habitly_project_complete/common/widgets/input_field.dart';
import 'package:habitly_project_complete/common/widgets/primary_button.dart';
import 'package:habitly_project_complete/core/constants/app_strings.dart';
import 'package:habitly_project_complete/core/utils/validators.dart';
import '../bloc/auth_bloc.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.signUp)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              Navigator.pop(context);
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
                children: [
                  inputField(
                      controller: _email,
                      label: AppStrings.email,
                      validator: Validators.email),
                  const SizedBox(height: 12),
                  inputField(
                      controller: _password,
                      label: AppStrings.password,
                      obscure: true,
                      validator: Validators.password),
                  const SizedBox(height: 12),
                  inputField(
                      controller: _confirm,
                      label: AppStrings.confirmPassword,
                      obscure: true,
                      validator: (v) {
                        if (v == null || v.isEmpty)
                          return 'Confirm your password';
                        if (v != _password.text)
                          return 'Passwords do not match';
                        return null;
                      }),
                  const SizedBox(height: 20),
                  primaryButton(
                    label: loading ? 'Loading...' : AppStrings.signUp,
                    onPressed: loading
                        ? () {}
                        : () {
                            if (_formKey.currentState!.validate()) {
                              context.read<AuthBloc>().add(AuthSignUpRequested(
                                  _email.text.trim(), _password.text));
                            }
                          },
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
