import 'lesson.dart';

class Course {
  final String title;
  final String description;

  final List<Lesson> lessons;

  Course({
    required this.title,
    required this.description,
    required this.lessons,
  });
}
