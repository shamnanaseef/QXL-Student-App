import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Models/siblings_dashboard_model.dart';
import 'package:qxlstudent/Providers/siblings_provider.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/student_homepage.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class ChildchooseCard extends ConsumerWidget {
  const ChildchooseCard({super.key});

  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
   final siblings = ref.watch(siblingsProvider);

 return Align(
  alignment: Alignment.topCenter, // 👈 key fix
  child: GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: siblings.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: siblings.length == 1 ? 1 : 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: siblings.length == 1 ? 1.4 : 0.75,
    ),
    itemBuilder: (context, index) {
      final sibling = siblings[index];
      
      return KeyedSubtree(
        key: ValueKey("${sibling.studentId}_$index"),
        child: Center(
          child: SizedBox(
            width: siblings.length == 1 ? 200 : double.infinity,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StudentHomepage(sibling: sibling),
                  ),
                );
              },
              child: SiblingCard(sibling: sibling),
            ),
          ),
        ),
      );
    },
  ),
);
}
}



class SiblingCard extends StatelessWidget {
  final Siblings sibling;

  const SiblingCard({super.key, required this.sibling});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.black.withOpacity(0.1), width: 1),
        gradient: LinearGradient(
          colors: [
            cardColor,
            cardColor.withOpacity(0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 🔵 Avatar with border
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: appColor.withOpacity(0.3), width: 2),
            ),
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey.shade100,
              backgroundImage: sibling.profileImage.isNotEmpty
                  ? NetworkImage(Url + sibling.profileImage)
                  : null,
              child: sibling.profileImage.isEmpty
                  ? ClipOval(
                      child: Image.asset(
                        'assets/images/student.jpg',
                        fit: BoxFit.cover,
                        width: 80,
                        height: 80,
                      ),
                    )
                  : null,
            ),
          ),

          const SizedBox(height: 14),

          // 🧑 Name
          Text(
            sibling.studentDetails!.name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: appColor,
              letterSpacing: 0.3,
            ),
          ),

          const SizedBox(height: 6),

          // 📘 Class badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: appColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              "Class ${sibling.studentDetails?.schoolClass}",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: appColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}