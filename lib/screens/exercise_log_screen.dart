import 'package:flutter/material.dart';

import '../models/logged_set.dart';

class ExerciseLogScreen extends StatefulWidget {
  final String exerciseName;
  final int totalSets;
  final int targetReps;

  const ExerciseLogScreen({
    super.key,
    required this.exerciseName,
    required this.totalSets,
    required this.targetReps,
  });

  @override
  State<ExerciseLogScreen> createState() => _ExerciseLogScreenState();
}

class _ExerciseLogScreenState extends State<ExerciseLogScreen> {
  final TextEditingController weightController =
      TextEditingController();

  final TextEditingController repsController =
      TextEditingController();

  int completedSetsCount = 0;

  final List<LoggedSet> completedSets = [];

  @override
  void dispose() {
    weightController.dispose();
    repsController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double progress = widget.totalSets == 0
        ? 0
        : completedSetsCount / widget.totalSets;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.exerciseName),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Exercise name
            Text(
              widget.exerciseName,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // Progress text
            Text(
              'Set $completedSetsCount of ${widget.totalSets} completed',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[400],
              ),
            ),

            const SizedBox(height: 12),

            // Progress bar
            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 30),

            // Weight
            TextField(
              controller: weightController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Weight (kg)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Reps
            TextField(
              controller: repsController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Reps',
                hintText: 'Target: ${widget.targetReps}',
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Complete set button
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: completedSetsCount >= widget.totalSets
                    ? null
                    : _completeSet,

                child: Text(
                  completedSetsCount >= widget.totalSets
                      ? 'WORKOUT COMPLETE'
                      : 'COMPLETE SET',
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Completed sets
            const Text(
              'Completed Sets',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (completedSets.isEmpty)
              Text(
                'No sets completed yet.',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 15,
                ),
              ),

            ...List.generate(
              completedSets.length,
              (index) {
                final LoggedSet set = completedSets[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [
                      Text(
                        '✓ Set ${index + 1}',
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        '${set.weight} kg × ${set.reps} reps',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _completeSet() {
    final double? weight =
        double.tryParse(weightController.text);

    final int? reps =
        int.tryParse(repsController.text);

    if (weight == null || reps == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter a valid weight and number of reps.',
          ),
        ),
      );

      return;
    }

    setState(() {
      completedSets.add(
        LoggedSet(
          weight: weight,
          reps: reps,
        ),
      );

      completedSetsCount++;

      weightController.clear();
      repsController.clear();
    });
  }
}