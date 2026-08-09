import 'exercise.dart';

class Workout {
  final String name;
  final DateTime date;
  final List<Exercise> exercises;

  const Workout({
    required this.name,
    required this.date,
    required this.exercises,
  });
}