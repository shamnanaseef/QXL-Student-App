import 'package:flutter/material.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/courseActivityMenu/material_page.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/courseActivityMenu/assignment_page.dart';
import 'package:qxlstudent/Screens/home_page.dart';
import 'package:qxlstudent/Screens/profile_page.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {

  int selectedIndex = 0;

  List<Widget> pages = [
    HomePage(),
    AssignmentPage(),
    MaterialPages(),
    ProfilePage(),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
        selectedItemColor: appColor,
        showSelectedLabels: true,      
        showUnselectedLabels: false, 
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
          
        },
        items:const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined),label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book_sharp),label: 'My Course'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_outlined),label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_3_outlined),label: 'Profile'),

        ]),

    );
  }
}