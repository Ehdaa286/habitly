// in presentation/pages/habit_list_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habitly_project_complete/features/habit/bloc/habit_bloc.dart';

import 'package:habitly_project_complete/presentation/widgets/habit_card.dart'; // Import your new widget

class HabitsListPage extends StatelessWidget {
  const HabitsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitBloc, HabitState>(
      builder: (context, state) {
        if (state is HabitLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is HabitLoaded) {
          final habits = state.habits;
          if (habits.isEmpty) {
            return const Center(
              child: Text(
                'No habits yet. Start adding some!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: habits.length,
            itemBuilder: (context, index) {
              final habit = habits[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: HabitCard(
                  habit: habit,
                  onToggle: () {
                    context.read<HabitBloc>().add(ToggleHabit(habit.id));
                  },
                  onDelete: () {
                    context.read<HabitBloc>().add(DeleteHabit(habit.id));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Habit deleted')),
                    );
                  },
                  // You can add an onTap for editing the habit later if you want
                  // onTap: () {
                  //   // Navigator.push...
                  // },
                ),
              );
            },
          );
        }
        return const Center(child: Text('Something went wrong.'));
      },
    );
  }
}