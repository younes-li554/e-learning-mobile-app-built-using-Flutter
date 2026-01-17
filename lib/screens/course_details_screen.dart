import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/lesson.dart';
import 'lesson_screen.dart';

// CourseDetailsScreen shows all lessons of a specific course
class CourseDetailsScreen extends StatelessWidget {
  // Receive the course from the previous screen
  final Course course;

  const CourseDetailsScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(course.title), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Course description at the top
            Text(
              course.description,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Progress bar (added here)
            LinearProgressIndicator(
              value: 0.4, // 40% completed (fake data)
              backgroundColor: Colors.grey[300],
              color: Colors.indigo,
            ),
            const SizedBox(height: 10),
            const Text('Progress: 40%'),
            const SizedBox(height: 20),

            // Heading for lessons
            const Text(
              'Lessons',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // List of lessons
            Expanded(
              child: ListView.builder(
                itemCount: course.lessons.length,
                itemBuilder: (context, index) {
                  final lesson = course.lessons[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      title: Text(lesson.title),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        // Navigate to LessonScreen and pass the selected lesson
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LessonScreen(lesson: lesson),
                          ),
                        );
                      },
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
