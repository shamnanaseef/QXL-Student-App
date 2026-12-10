import 'package:flutter/material.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class TodaysSessions extends StatelessWidget {
  const TodaysSessions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      height: 100,

     
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, index) {
          return Card(
            elevation: 5,
            color: cardColor,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            clipBehavior: Clip.antiAlias,
            child: SizedBox(
              width: 200.0,
              child: ListTile(
                leading: Icon(Icons.library_books_outlined,color: appColor ,),
                title: Text(
                  'Maths $index',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(color: appColor)),
                
                subtitle: Text(
                  '08.00 pm -09.00pm',
                  style: TextStyle(fontSize: 10, color: appColor),
                ),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(width: 10);
        },
       
      ),
    );
  }
}
