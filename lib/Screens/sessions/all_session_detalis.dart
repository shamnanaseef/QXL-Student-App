import 'package:flutter/material.dart';
import 'package:qxlstudent/Screens/sessions/cancelled_session.dart';
import 'package:qxlstudent/Screens/sessions/previous_session_list.dart';
import 'package:qxlstudent/Screens/sessions/upcoming_session_list.dart';
import 'package:qxlstudent/constants/icon_box.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class AllSession extends StatefulWidget {
  final int classroomId;
  const AllSession({super.key, required this.classroomId});

  @override
  State<AllSession> createState() => _AllSessionState();
}

class _AllSessionState extends State<AllSession>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(15.0),
          ),
          child: AppBar(
            backgroundColor: appColor,
            title:Text(
              "All Sessions",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconBox(icon: Icons.more_vert_outlined),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 8, right: 8),
                child: IconBox(icon: Icons.person),
              ),
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            SizedBox(height: 16),
            SizedBox(
              height: 48,
              child: TabBar(
                controller: _tabController,
                isScrollable:true,
                indicator: BoxDecoration(),
                dividerColor: Colors.transparent,
                labelPadding: EdgeInsets.all(2),
              
                tabs: [
                  Tab(child: _buildTabButton("Prevoius Sessions", 0)),
                  Tab(child: _buildTabButton("Upcoming Sessions", 1)),
                  Tab(child: _buildTabButton("Cancelled Sessions", 2)),
                ],
              ),
            ),

            SizedBox(height: 10),
            Divider(
              color: dividerColor,
              thickness: 1.0,
              indent: 10,
              endIndent: 10,
              height: 4,
            ),
            Divider(
              color: dividerColor,
              thickness: 1.0,
              indent: 10,
              endIndent: 10,
              height: 4,
            ),
            SizedBox(height: 20),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  PreviousSessionList(classroomId: widget.classroomId),
                  UpcomingSessionList(classroomId: widget.classroomId),
                  CancelledSession(classroomId: widget.classroomId)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String text, int index) {
    return AnimatedBuilder(
      animation: _tabController.animation!,
      builder: (context, child) {
        bool active = _tabController.index == index;
        return Container(
          // margin: EdgeInsets.symmetric(horizontal: 2),
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: active ? appColor : Colors.grey[300],
            borderRadius: BorderRadius.circular(25),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: active ? Colors.white : Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: 12
            ),
          ),
        );
      },
    );
  }
}
