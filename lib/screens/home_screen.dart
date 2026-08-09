import 'package:flutter/material.dart';
import 'workout_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IronLog'),
      ),

    body: Padding(
  padding: const EdgeInsets.all(20),

  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      const Text(
        'Good evening 👋',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 6),

      Text(
        'Ready to train?',
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey[400],
        ),
      ),

      const SizedBox(height: 25),

      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "TODAY'S WORKOUT",
              style: TextStyle(
                color: Colors.green[400],
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Push Day',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              'Chest • Shoulders • Triceps',
              style: TextStyle(
                color: Colors.grey[400],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WorkoutScreen(),
                    ),
                  );
                },
                child: const Text('START WORKOUT'),
              ),
            ),
          ],
        ),
      ),
    ],
  ),
),
    );
  }
}