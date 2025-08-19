// In lib/features/habit/presentation/bloc/habit_state.dart

part of 'habit_bloc.dart';

abstract class HabitState extends Equatable {
  @override
  List<Object?> get props => [];
}

class HabitInitial extends HabitState {}

class HabitLoading extends HabitState {}

class HabitLoaded extends HabitState {
  final List<Habit> habits;
  HabitLoaded(this.habits);

  @override
  List<Object?> get props => [habits];
}

class HabitError extends HabitState {
  final String message;
  HabitError(this.message);

  @override
  List<Object?> get props => [message];
}