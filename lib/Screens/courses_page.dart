import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Models/siblings_dashboard_model.dart';
import 'package:qxlstudent/Providers/siblings_provider.dart';
import 'package:qxlstudent/Screens/sessions/all_session_detalis.dart';
import 'package:qxlstudent/Widgets/enrolled_course_list.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class CoursesPage extends ConsumerWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final siblings = ref.watch(siblingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Courses"),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: siblings.length,
        itemBuilder: (context, index) {
          final sibling = siblings[index];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Student Header
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  sibling.studentDetails?.name ?? "",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  "Class ${sibling.studentDetails?.schoolClass ?? ""}",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              EnrolledCourseList(sibling: sibling),

             
              const SizedBox(height: 30),
            ],
          );
        },
      ),
    );
  }
}



class CourseCard extends StatelessWidget {

  final Siblings sibling;
  final SiblingsClassroom classroom;

  const CourseCard({
    super.key,
    required this.sibling,
    required this.classroom,
  });

  @override
  Widget build(BuildContext context) {

    final course = classroom.course;
    final tutor = classroom.course?.tutor?.name;

    return GestureDetector(
      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                AllSession(classroomId: classroom.id),
          ),
        );

      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
            )
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              child: Image.network(
                Url + (course?.courseImage ?? ""),
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    course?.title ?? "",
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    
                      
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [

                      const Icon(
                        Icons.person,
                        size: 18,
                      ),

                      const SizedBox(width: 5),

                      Expanded(
                        child: Text(
                          tutor ?? "-",
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [

                      const Icon(
                        Icons.menu_book,
                        size: 18,
                      ),

                      const SizedBox(width: 5),

                      Expanded(
                        child: Text(
                          classroom.course!.title,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  LinearProgressIndicator(
                    value: .65,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "13 of 20 Sessions Completed",
                  ),

                  const SizedBox(height: 15),

                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text("View Course"),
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