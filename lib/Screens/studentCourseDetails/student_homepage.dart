import 'package:flutter/material.dart';
import 'package:qxlstudent/Models/siblings_dashboard_model.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/courseActivityMenu/course_activity.dart';
import 'package:qxlstudent/Screens/studentCourseDetails/student_profile_page.dart';
import 'package:qxlstudent/Widgets/enrolled_course_list.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class StudentHomepage extends StatefulWidget {
  final Siblings sibling;
  const StudentHomepage({super.key, required this.sibling});

  @override
  State<StudentHomepage> createState() => _StudentHomepageState();
}

class _StudentHomepageState extends State<StudentHomepage> {
  double scrollOffset = 0.0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NotificationListener<ScrollNotification>(
          // 🚫 Only listen to OUTER scroll — not tab content scroll
          onNotification: (scroll) {
            if (scroll is ScrollUpdateNotification &&
                scroll.metrics.axis == Axis.vertical) {
              setState(() => scrollOffset = scroll.metrics.pixels);
            }
            return false;
          },

          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              final bool isCollapsed = scrollOffset > 70;

              return [
                SliverOverlapAbsorber(
                  handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                    context,
                  ),
                  sliver: SliverAppBar(
                    pinned: true,
                    expandedHeight: 200,
                    backgroundColor: appColor,
                    elevation: 0,

                    title: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  },
                      child:
                          isCollapsed
                              ? Row(
                               // key: const ValueKey("collapsed"),
                                children: [
                                  CircleAvatar(
                                    radius: 16,
                                    backgroundImage: NetworkImage(
                                      Url + widget.sibling.profileImage,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    widget.sibling.studentDetails!.name,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              )
                              : const Text(
                                "Student Profile",
                              //  key: ValueKey("expanded"),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                    ),

                    flexibleSpace: FlexibleSpaceBar(
                      background: Container(
                        color: appColor,
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 60,
                        ),
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundImage: NetworkImage(
                                  Url + widget.sibling.profileImage,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.sibling.studentDetails?.name?? '' ,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                   'Class ${widget.sibling.studentDetails?.schoolClass}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    bottom: const TabBar(
                      indicatorColor: Colors.white,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white38,
                      tabs: [
                        Tab(text: 'Courses'),
                        Tab(text: 'More'),
                        Tab(text: 'Profile'),
                      ],
                    ),
                  ),
                ),
              ];
            },

            body: TabBarView(
              children: [
                _tabContent(EnrolledCourseList(sibling: widget.sibling)),
                _tabContent(StudentMenuPage(sibling:widget.sibling)),
                _tabContent(StudentProfilePage(sibling: widget.sibling)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tabContent(Widget screens) {
    return SafeArea(
      top: false,
      child: Builder(
        builder: (context) {
          return CustomScrollView(
            slivers: [
              SliverOverlapInjector(
                handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                  context,
                ),
              ),
              SliverToBoxAdapter(child: screens),
            ],
          );
        },
      ),
    );
  }
}
