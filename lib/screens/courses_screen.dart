import 'package:flutter/material.dart';
import '../models/course.dart'; // Course model
import '../models/lesson.dart'; // Lesson model
import '../widgets/course_card.dart'; // Reusable CourseCard widget
import 'course_details_screen.dart'; // Navigate to course details
import 'api_demo_screen.dart'; // API Demo Screen

// CoursesScreen displays a list of courses with search, favorites, and API demo
class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  // Step 1: Sample local data
  final List<Course> allCourses = [
    Course(
      title: 'Flutter Basics',
      description: 'Learn the fundamentals of Flutter',
      lessons: [
        Lesson(title: 'Introduction', content: 'What is Flutter?'),
        Lesson(title: 'Setup', content: 'How to setup Flutter SDK'),
      ],
    ),
    Course(
      title: 'Dart Essentials',
      description: 'Master the Dart programming language',
      lessons: [
        Lesson(title: 'Variables', content: 'Understanding variables'),
        Lesson(title: 'Functions', content: 'How to write functions'),
      ],
    ),
    Course(
      title: 'UI Design',
      description: 'Create beautiful UI in Flutter',
      lessons: [
        Lesson(title: 'Widgets', content: 'Stateless & Stateful Widgets'),
        Lesson(title: 'Themes', content: 'Material Design & Themes'),
      ],
    ),
  ];

  // Step 2: Map to store favorite status for each course
  Map<String, bool> favorites = {};

  // Step 3: Controller for search input
  TextEditingController searchController = TextEditingController();

  // Step 4: Filtered list based on search
  List<Course> filteredCourses = [];

  @override
  void initState() {
    super.initState();
    // Initialize filteredCourses with all courses
    filteredCourses = List.from(allCourses);

    // Initialize favorites map with false
    for (var course in allCourses) {
      favorites[course.title] = false;
    }
  }

  // Step 5: Function to filter courses based on search text
  void filterCourses(String query) {
    final lowerQuery = query.toLowerCase();
    setState(() {
      filteredCourses = allCourses
          .where((course) =>
              course.title.toLowerCase().contains(lowerQuery) ||
              course.description.toLowerCase().contains(lowerQuery))
          .toList();
    });
  }

  // Step 6: Toggle favorite status
  void toggleFavorite(String title) {
    setState(() {
      favorites[title] = !(favorites[title] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            // Step 7: Search TextField
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: 'Search Courses',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: filterCourses, // Call filter function on typing
            ),
            const SizedBox(height: 10),

            // Step 8: Expanded list of courses
            Expanded(
              child: ListView.builder(
                itemCount: filteredCourses.length,
                itemBuilder: (context, index) {
                  final course = filteredCourses[index];
                  final isFavorite = favorites[course.title] ?? false;

                  // Step 9: Use reusable CourseCard with favorite button
                  return CourseCard(
                    course: course,
                    onTap: () {
                      // Navigate to CourseDetailsScreen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CourseDetailsScreen(course: course),
                        ),
                      );
                    },

                    // Favorite icon inside the card
                    trailingWidget: IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        toggleFavorite(course.title); // Toggle favorite
                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // Step 10: Button to open API Demo Screen
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ApiDemoScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.lightbulb),
              label: const Text('Learning Tip (API)'),
            ),
          ],
        ),
      ),
    );
  }
}
