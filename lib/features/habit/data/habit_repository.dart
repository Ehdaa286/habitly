import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:habitly_project_complete/features/habit/data/models/habit_model.dart';

class HabitRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _habitsCollection {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception("User is not authenticated");
    }
    return _firestore.collection('users').doc(user.uid).collection('habits');
  }
  Future<void> addHabit(Habit habit) async {
    try {
      await _habitsCollection.doc(habit.id).set(habit.toMap());
    } catch (e) {
      throw Exception('Failed to add habit: $e');
    }
  }
  Future<void> updateHabit(Habit habit) async {
    try {
      await _habitsCollection.doc(habit.id).update(habit.toMap());
    } catch (e) {
      throw Exception('Failed to update habit: $e');
    }
  }

  Stream<List<Habit>> watchHabits() {
    return _habitsCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Habit.fromMap(doc.data())).toList();
    });
  }
  Future<void> toggleHabit(String habitId, bool completed) async {
    try {
      await _habitsCollection.doc(habitId).update({'completedToday': completed});
    } catch (e) {
      throw Exception('Failed to toggle habit: $e');
    }
  }

  Future<void> deleteHabit(String habitId) async {
    try {
      await _habitsCollection.doc(habitId).delete();
    } catch (e) {
      throw Exception('Failed to delete habit: $e');
    }
  }
}