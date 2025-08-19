import 'package:flutter/material.dart';
import 'package:habitly_project_complete/features/habit/data/models/habit_model.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  const HabitCard({
    Key? key,
    required this.habit,
    required this.onToggle,
    required this.onDelete,
    this.onTap,
  }) : super(key: key);

  Color _colorForIndex(String id) {
    final colors = [
      const Color(0xFFb085f5),
      const Color(0xFF78b9ff),
      const Color(0xFFFFC08A),
    ];
    final v = id.codeUnitAt(0) % colors.length;
    return colors[v];
  }

  @override
  Widget build(BuildContext context) {
    final bg = _colorForIndex(habit.id);
    return Material(
      borderRadius: BorderRadius.circular(12),
      color: bg.withOpacity(0.95),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _DialProgress(percent: habit.completedToday ? 1.0 : 0.0),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      habit.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      habit.description.isEmpty ? 'No description' : habit.description,
                      style: const TextStyle(color: Colors.black54),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete, color: Colors.black54),
              ),
              IconButton(
                onPressed: onToggle,
                icon: Icon(
                  habit.completedToday ? Icons.check_box : Icons.check_box_outline_blank,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DialProgress extends StatelessWidget {
  final double percent;
  const _DialProgress({Key? key, required this.percent}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = 44.0;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white24,
            ),
          ),
          CircularProgressIndicator(
            value: percent,
            strokeWidth: 3,
            color: Colors.white,
          ),
          if (percent == 1.0)
            const Icon(Icons.check, size: 18, color: Colors.white),
        ],
      ),
    );
  }
}