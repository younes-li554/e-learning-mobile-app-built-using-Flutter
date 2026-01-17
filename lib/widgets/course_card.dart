import 'package:flutter/material.dart';
import '../models/course.dart';

// Reusable widget to display a course card
class CourseCard extends StatelessWidget {
  final Course course;
  final VoidCallback onTap;
  final Widget? trailingWidget; // optional widget for icons

  const CourseCard({
    super.key,
    required this.course,
    required this.onTap,
    this.trailingWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.school, color: Colors.indigo),
        title: Text(course.title),
        subtitle: Text(course.description),
        trailing: trailingWidget ?? const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
