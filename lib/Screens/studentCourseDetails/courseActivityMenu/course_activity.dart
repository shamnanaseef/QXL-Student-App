
import 'package:flutter/material.dart';
import 'package:qxlstudent/Models/siblings_dashboard_model.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/courseActivityMenu/assignment_page.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/courseActivityMenu/attendance_page.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/courseActivityMenu/homework.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/courseActivityMenu/material_page.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class StudentMenuPage extends StatelessWidget {
  final Siblings sibling;
  const StudentMenuPage({super.key, required this.sibling});

  @override
  Widget build(BuildContext context) {
   

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
          child: Column(
            children: [
              const SizedBox(height: 16),
              _menuTile(
                context,
                icon: Icons.menu_book_outlined,
                title: "Materials",
                page:  MaterialPages(),),
              _menuTile(
                context,
                icon:Icons.edit,
                title:  "Homework",
                page:  Homework()),
              _menuTile(
                context,
                icon:Icons.calendar_month,
                title:  "Attendance",
                page: AttendancePages(sibling: sibling)),
              _menuTile(
                context,
                icon:Icons.assignment,
                title:  "Assignments",
                page: const AssignmentPage()),
              _menuTile(
                context,
                icon:Icons.file_copy,
                title:  "Notes",
                page: const AssignmentPage()),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuTile(BuildContext context,
      {required IconData icon,
      required String title,
      required Widget page}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical:8),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color:appColor),
        title: Text(
          title,
          style: Textstyle.courseTitle
        ),
        
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }
}
