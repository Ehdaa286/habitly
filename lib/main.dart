import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';

import 'features/auth/data/repositories/auth_repository_interface.dart';
import 'features/auth/data/repositories/firebase_auth_repository.dart';
import 'features/habit/data/habit_repository.dart';

import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/habit/bloc/habit_bloc.dart';
import 'core/theme/theme_cubit.dart';

import 'core/routes/route_generator.dart';
import 'core/routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<IAuthRepository>(
          create: (context) => FirebaseAuthRepository(),
        ),
        RepositoryProvider<HabitRepository>(
          create: (context) => HabitRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(
              context.read<IAuthRepository>(),
            )..add(AuthCheckRequested()),
          ),
          BlocProvider<HabitBloc>(
            create: (context) => HabitBloc(
              habitRepository: context.read<HabitRepository>(),
            )..add(LoadHabits()),
          ),
          BlocProvider<ThemeCubit>(
            create: (context) => ThemeCubit(),
          ),
        ],
        child: Builder(
          builder: (context) {
            final authRepo = context.read<IAuthRepository>();
            final habitRepo = context.read<HabitRepository>();

            return MaterialApp(
              title: 'Habitly',
              debugShowCheckedModeBanner: false,
              themeMode: context.watch<ThemeCubit>().state,
              theme: ThemeData(
                brightness: Brightness.light,
                useMaterial3: true,
              ),
              darkTheme: ThemeData(
                brightness: Brightness.dark,
                useMaterial3: true,
              ),
              initialRoute: AppRoutes.splash,
              onGenerateRoute: (settings) => RouteGenerator.generateRoute(
                settings,
                authRepo,
                habitRepo,
              ),
            );
          },
        ),
      ),
    );
  }
}