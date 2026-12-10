import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Models/siblings_dashboard_model.dart';
import 'package:qxlstudent/Providers/session_provider.dart';



class AttendancePages extends ConsumerStatefulWidget {
  final Siblings sibling;

  const AttendancePages({
    super.key,
    required this.sibling
  });

  @override
  ConsumerState<AttendancePages> createState() => _AttendancePagesState();
}

class _AttendancePagesState extends ConsumerState<AttendancePages> {
  SiblingsClassroom? selectedCourse;

  @override
  Widget build(BuildContext context) {

    final sessionAsync = selectedCourse == null
    ? null
    : ref.watch(sessionProvider(selectedCourse!.id));


    return Scaffold(
      appBar: AppBar(title: const Text("Attendance")),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10,),
            // ____ Drop Down ----
            DropdownButtonFormField<SiblingsClassroom>(
               isExpanded: true,
                decoration: InputDecoration(
                  labelText: "Select Course",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                value: selectedCourse,
                items: widget.sibling.classrooms.map((classroom) {
                  return DropdownMenuItem<SiblingsClassroom>(
                    value: classroom,
                    child: Text(classroom.course?.title ?? ""),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCourse = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              if (selectedCourse == null)
                const Expanded(
                  child: Center(
                    child: Text("Please select a course"),
                  ),
                )
              else

          
              
            // ---- TOP 3 CARDS ----
           
          
            Expanded(
              child: sessionAsync!.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),

                error: (error, _) => Center(
                  child: Text(error.toString()),
                ),

               data: (response) {

                  final totalSessions = response.totalSessions;
                  final completedSessions = response.previousSessions.sessions
                      .where((e) => 
                          e.status == "Completed").length;

                  final present = response.previousSessions.sessions
                      .where((e) =>
                          e.attendanceStatus == "Present" ||
                          e.attendanceStatus == "Late")
                      .length;
                  
                  final recentAttendance = response.previousSessions.sessions;

                      return Column(
                        children: [

                          /// Summary Cards
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _statCard(
                                title: "Total",
                                value: totalSessions.toString(),
                                color: Colors.blue,
                                icon: Icons.school,
                              ),
                              _statCard(
                                title: "Completed",
                                value: completedSessions.toString(),
                                color: Colors.orange,
                                icon: Icons.check_circle_outline,
                              ),
                              _statCard(
                                title: "Present",
                                value: present.toString(),
                                color: Colors.green,
                                icon: Icons.check_circle,
                              ),
                            ],
                          ),

                       const SizedBox(height: 30),

                        // Heading
                        const Text(
                          "Recent Attendance",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                      const SizedBox(height: 10),
                      Expanded(
                       child: recentAttendance.isEmpty
                          ? const Center(
                              child: Text("No attendance available"),
                            )
                          : ListView.builder(
                              itemCount: recentAttendance.length,
                              itemBuilder: (context, index) {
                                final session = recentAttendance[index];

                                return _attendanceTile(
                                  date: session.date,
                                  status: session.attendanceStatus ?? "-",
                                  remarks: session.attendanceRemarks ?? "-",
                                );
                              },
                            ),
                    ),
                ],
               );
              },
              ),   
            ),
          ],
        ),
      ),
    );
  }



  // ----- CARD WIDGET -----
  Widget _statCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),

      child: Column(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withOpacity(0.18),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }





  // ----- RECENT ATTENDANCE TILE -----
  Widget _attendanceTile({
    required String date,
    required String status,
    required String remarks,})
     {
          final isPresent =
              status == "Present" || status == "Late";
          Color statusColor;

            switch (status.toLowerCase()) {
              case "present":
                statusColor = Colors.green;
                break;

              case "late":
                statusColor = Colors.orange;
                break;

              case "absent":
                statusColor = Colors.red;
                break;

              case "noshow":
              case "no show":
                statusColor = Colors.grey;
                break;

              default:
                statusColor = Colors.blueGrey;
            }

  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// Date + Status
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              date.split("T").first,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: isPresent
                    ? Colors.green.shade100
                    : Colors.red.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                status,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: statusColor
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        Text(
          remarks,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontSize: 13,
          ),
        ),
      ],
    ),
  );
}
}