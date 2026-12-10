import 'package:flutter/material.dart';
import 'package:qxlstudent/Screens/courses_page.dart';
import 'package:qxlstudent/Screens/settings_page.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/courseActivityMenu/material_page.dart';
import 'package:qxlstudent/Screens/home_page.dart';

import 'package:qxlstudent/constants/textstyle.dart';

class CustomBottomNavExample extends StatefulWidget {
  const CustomBottomNavExample({super.key});

  @override
  State<CustomBottomNavExample> createState() => _CustomBottomNavExampleState();
}

class _CustomBottomNavExampleState extends State<CustomBottomNavExample> {
  int _selectedIndex = 0;

    List<Widget> pages = [
    HomePage(),
    CoursesPage(),
    MaterialPages(),
    SettingsPage(),
  ];

  final List<String> _labels = ["Home", "Courses","Materials", "Settings"];
  final List<IconData> _icons = [Icons.home_outlined, Icons.menu_book_outlined,Icons.assignment_outlined, Icons.settings];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       extendBody: true,
      body:pages[_selectedIndex],
      bottomNavigationBar: Container(
       
        padding: EdgeInsets.symmetric(vertical: 10),
         decoration: BoxDecoration(
          color: const Color(0xFFF5F5FA),
          border: BorderDirectional(top: BorderSide(color: Colors.black26)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFF5F5FA),
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
           borderRadius: BorderRadius.only(
             topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_labels.length, (index) {
            final isSelected = _selectedIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Color(0x1A63B4FF) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      _icons[index],
                      color: isSelected ?appColor: Colors.grey,
                    ),
                    if (isSelected) ...[
                      SizedBox(width: 3),
                      Text(
                        _labels[index],
                        style: TextStyle(
                          color: appColor,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}