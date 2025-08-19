
class Habit {
  final String id;
  final String title;
  final String description;
  final bool completedToday;

  Habit({
    required this.id,
    required this.title,
    required this.description,
    required this.completedToday,
  });

  factory Habit.fromMap(Map<String, dynamic> map) {
    return Habit(
      id: map['id'],
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      completedToday: map['completedToday'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'completedToday': completedToday,
    };
  }

  Habit copyWith({
    String? id,
    String? title,
    String? description,
    bool? completedToday,
  }) {
    return Habit(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      completedToday: completedToday ?? this.completedToday,
    );
  }
}