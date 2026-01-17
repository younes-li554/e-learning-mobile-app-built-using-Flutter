import 'package:flutter/material.dart';
import '../models/lesson.dart';

// LessonScreen displays the content of a single lesson
class LessonScreen extends StatelessWidget {
  // Receive the lesson to display
  final Lesson lesson;

  const LessonScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Display lesson title in the AppBar
        title: Text(lesson.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        // SingleChildScrollView allows scrolling
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Lesson content text
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  lesson.content,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.6, // Better line spacing
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Next lesson button (logic added later)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Next lesson logic will be implemented later
                  Navigator.pop(context);
                },
                child: const Text('Next Lesson'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
