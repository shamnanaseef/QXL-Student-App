
                        



import 'package:flutter/material.dart';
import 'package:qxlstudent/Models/loginResponse/sibling.dart';
import 'package:qxlstudent/Screens/sessions/all_session_detalis.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class EnrolledCourseList extends StatefulWidget {
  final Sibling sibling;
  const EnrolledCourseList({super.key, required this.sibling});

  @override
  State<EnrolledCourseList> createState() => _EnrolledCourseListState();
}


  

class _EnrolledCourseListState extends State<EnrolledCourseList> {

  //  List courses = [];

  //  @override
  //  void initState(){
  //   super.initState();
  //   readJson();
  //  }

  // Future<void> readJson () async {
  //   final String response = await rootBundle.loadString('assets/sample.json');
  //   final data = await jsonDecode(response);
  //   setState(() {
  //     courses = data["courses"];
  //   });
   
    
  // }

  @override
  Widget build(BuildContext context) {
    final classrooms = widget.sibling.classrooms;
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15),
      child: ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount:classrooms.length,
        itemBuilder: (context, index) {
          final classroom = classrooms[index];
          final course = classroom.course;
          return GestureDetector(
            onTap: () {
              
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>AllSession(classroomId :widget.sibling.classrooms[index].id)));
            },
            child: Card(
              elevation: 4,
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              child: Container(
                height: 88,
                decoration: BoxDecoration(
                  border: Border.all(color: cardColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: appColor,
                    radius: 20,
                    child: Icon(Icons.menu_book_rounded,color: iconColor,)),
                  title: Text(course.title,style: Textstyle.courseTitle,),
                  subtitle: Text(
                    course.shortDescription ?? '',
                    style: TextStyle(fontSize: 8,color: appColor),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>AllSession(classroomId :widget.sibling.classrooms[index].id)));
                    },
                    icon:Icon(Icons.arrow_forward_ios_outlined,color: appColor,size: 14,),
                ),
              ),
              )
            ),
          );
        },
      ),
    );
  }
}

