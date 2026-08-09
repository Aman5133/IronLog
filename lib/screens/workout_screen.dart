import 'package:flutter/material.dart';

import '../models/exercise.dart';
import 'exercise_log_screen.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  final List<Exercise> exercises = const [
    Exercise(
      name: 'Bench Press',
      muscle: 'Chest',
      sets: 3,
      reps: 10,
    ),
    Exercise(
      name: 'Incline Dumbbell Press',
      muscle: 'Upper Chest',
      sets: 3,
      reps: 10,
    ),
    Exercise(
      name: 'Shoulder Press',
      muscle: 'Shoulders',
      sets: 3,
      reps: 10,
    ),
    Exercise(
      name: 'Tricep Pushdown',
      muscle: 'Triceps',
      sets: 3,
      reps: 12,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Push Day'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Today's Workout",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              '${exercises.length} Exercises',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[400],
              ),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: ListView.builder(
                itemCount: exercises.length,

                itemBuilder: (context, index) {
                  final exercise = exercises[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),

                    child: ExerciseCard(
                      exercise: exercise,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExerciseCard extends StatelessWidget {
  final Exercise exercise;

  const ExerciseCard({
    super.key,
    required this.exercise,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ExerciseLogScreen(
              exerciseName: exercise.name,
              totalSets: exercise.sets,
              targetReps: exercise.reps,
            ),
          ),
        );
      },

      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(18),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              exercise.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              exercise.muscle,
              style: TextStyle(
                color: Colors.grey[400],
              ),
            ),

            const SizedBox(height: 12),

            Text(
              '${exercise.sets} Sets × ${exercise.reps} Reps',
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}