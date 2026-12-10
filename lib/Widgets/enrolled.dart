import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class EnrolledCourseList1 extends StatefulWidget {
  const EnrolledCourseList1({super.key});

  @override
  State<EnrolledCourseList1> createState() => _EnrolledCourseList1State();
}


  

class _EnrolledCourseList1State extends State<EnrolledCourseList1> {

   List courses = [];

   @override
   void initState(){
    super.initState();
    readJson();
   }

  Future<void> readJson () async {
    final String response = await rootBundle.loadString('assets/sample.json');
    final data = await jsonDecode(response);
    setState(() {
      courses = data["courses"];
    });
   
    
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 15, right: 15),
        child: ListView.builder(
          scrollDirection: Axis.vertical,
          itemCount:courses.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              child: Container(
                height: 88,
                decoration: BoxDecoration(
                  border: Border.all(color: appColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: appColor,
                    radius: 20,
                    child: Icon(Icons.menu_book_rounded,color: iconColor,)),
                  title: Text(courses[index]['title'],style: Textstyle.courseTitle,),
                  subtitle: Text(
                    courses[index]['tutor'],
                    style: TextStyle(fontSize: 12,color: Colors.white),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios_outlined,color: iconColor,size: 14,),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
