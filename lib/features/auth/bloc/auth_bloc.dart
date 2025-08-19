import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/auth_repository.dart';

// Events
abstract class AuthEvent {}

class AuthStarted extends AuthEvent {}

class AuthLoginRequested extends AuthEvent {
  final String email, password;
  AuthLoginRequested(this.email, this.password);
}

class AuthSignupRequested extends AuthEvent {
  final String email, password;
  AuthSignupRequested(this.email, this.password);
}

class AuthLogoutRequested extends AuthEvent {}

class _AuthUserChanged extends AuthEvent {
  final User? user;
  _AuthUserChanged(this.user);
}

// States
abstract class AuthState {
  get email => null;

  get userEmail => null;

  get user => null;
}

class AuthUnknown extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
  final User user;
  Authenticated(this.user);
}

class Unauthenticated extends AuthState {
  final String? message;
  Unauthenticated([this.message]);
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  StreamSubscription<User?>? _sub;

  AuthBloc({required this.authRepository}) : super(AuthUnknown()) {
    on<AuthStarted>((e, emit) => _onStarted(emit));
    on<AuthLoginRequested>(_onLogin);
    on<AuthSignupRequested>(_onSignup);
    on<AuthLogoutRequested>(_onLogout);
    on<_AuthUserChanged>(_onUserChanged);
  }

  void start() {
    add(AuthStarted());
    _sub = authRepository
        .authStateChanges()
        .listen((u) => add(_AuthUserChanged(u)));
  }

  Future<void> _onStarted(Emitter<AuthState> emit) async {
    final u = authRepository.currentUser;
    emit(u != null ? Authenticated(u) : Unauthenticated());
  }

  Future<void> _onUserChanged(
      _AuthUserChanged e, Emitter<AuthState> emit) async {
    emit(e.user != null ? Authenticated(e.user!) : Unauthenticated());
  }

  Future<void> _onLogin(AuthLoginRequested e, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.login(e.email, e.password);
    } catch (err) {
      emit(Unauthenticated(err.toString()));
    }
  }

  Future<void> _onSignup(AuthSignupRequested e, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await authRepository.signup(e.email, e.password);
    } catch (err) {
      emit(Unauthenticated(err.toString()));
    }
  }

  Future<void> _onLogout(AuthLogoutRequested e, Emitter<AuthState> emit) async {
    await authRepository.logout();
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
