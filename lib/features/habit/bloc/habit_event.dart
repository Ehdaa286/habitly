// in lib/features/habit/presentation/bloc/habit_event.dart

part of 'habit_bloc.dart';

abstract class HabitEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadHabits extends HabitEvent {}

class HabitsReceived extends HabitEvent {
  final List<Habit> habits;
  HabitsReceived(this.habits);

  @override
  List<Object?> get props => [habits];
}

class AddHabit extends HabitEvent {
  final Habit habit;
  AddHabit(this.habit);

  @override
  List<Object?> get props => [habit];
}

class UpdateHabit extends HabitEvent {
  final Habit habit;
  UpdateHabit(this.habit);

  @override
  List<Object?> get props => [habit];
}

class ToggleHabit extends HabitEvent {
  final String id;
  ToggleHabit(this.id);

  @override
  List<Object?> get props => [id];
}

class DeleteHabit extends HabitEvent {
  final String id;
  DeleteHabit(this.id);

  @override
  List<Object?> get props => [id];
}