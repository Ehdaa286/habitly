import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:habitly_project_complete/features/habit/data/habit_repository.dart';
import 'package:habitly_project_complete/features/habit/data/models/habit_model.dart';

part 'habit_event.dart';
part 'habit_state.dart';

class HabitBloc extends Bloc<HabitEvent, HabitState> {
  final HabitRepository habitRepository;
  StreamSubscription<List<Habit>>? _habitSubscription;

  HabitBloc({required this.habitRepository}) : super(HabitInitial()) {
    on<LoadHabits>(_onLoadHabits);
    on<HabitsReceived>(_onHabitsReceived);
    on<AddHabit>(_onAddHabit);
    on<UpdateHabit>(_onUpdateHabit);
    on<ToggleHabit>(_onToggleHabit);
    on<DeleteHabit>(_onDeleteHabit);
  }

  Future<void> _onLoadHabits(LoadHabits event, Emitter<HabitState> emit) async {
    emit(HabitLoading());
    await _habitSubscription?.cancel();
    _habitSubscription = habitRepository.watchHabits().listen(
          (habits) => add(HabitsReceived(habits)),
          onError: (error) => emit(HabitError(error.toString())),
        );
  }

  void _onHabitsReceived(HabitsReceived event, Emitter<HabitState> emit) {
    emit(HabitLoaded(event.habits));
  }

  Future<void> _onAddHabit(AddHabit event, Emitter<HabitState> emit) async {
    try {
      await habitRepository.addHabit(event.habit);
    } catch (e) {
      emit(HabitError(e.toString()));
    }
  }

  Future<void> _onUpdateHabit(UpdateHabit event, Emitter<HabitState> emit) async {
    try {
      await habitRepository.updateHabit(event.habit);
    } catch (e) {
      emit(HabitError(e.toString()));
    }
  }

  Future<void> _onToggleHabit(ToggleHabit event, Emitter<HabitState> emit) async {
    if (state is HabitLoaded) {
      try {
        final habit = (state as HabitLoaded).habits.firstWhere((h) => h.id == event.id);
        await habitRepository.toggleHabit(event.id, !habit.completedToday);
      } catch (e) {
        emit(HabitError(e.toString()));
      }
    }
  }

  Future<void> _onDeleteHabit(DeleteHabit event, Emitter<HabitState> emit) async {
    try {
      await habitRepository.deleteHabit(event.id);
    } catch (e) {
      emit(HabitError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _habitSubscription?.cancel();
    return super.close();
  }
}