import 'package:flutter/material.dart';
import 'package:qxlstudent/Models/session_model.dart';
import 'package:qxlstudent/constants/date_time_functions.dart';
import 'package:qxlstudent/constants/icon_box.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class PreviousSessionDetailsPage extends StatelessWidget {
  final session;
  const PreviousSessionDetailsPage({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
   
    final fullyCoveredTopics = session.topicsCovered
      .where((topic) => topic.coveredStatus.toLowerCase() == "full")
      .toList();

  final partiallyCoveredTopics = session.topicsCovered
      .where((topic) => topic.coveredStatus.toLowerCase() == "partial")
      .toList();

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
              "Session Details",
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
     
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Session Info Card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow(Icons.calendar_today, 'Date',formatDate(session.date)),
                    const SizedBox(height: 8),
                    _infoRow(Icons.access_time, 'Time', "${formatTime(session.fromTime)} - ${formatTime(session.toTime)}"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Topics Covered
            _sectionHeader('Topics Covered'),
            _topicsList(session.topicsCovered),

            const SizedBox(height: 16),


            // Notes Section
            _sectionHeader('Notes / Remarks'),
            _notesCard(session.attendanceRemarks ?? "No notes available"),


            const SizedBox(height: 16),

            

            
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[700], size: 20),
        const SizedBox(width: 8),
        Text(
          '$title: ',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 15),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _sectionHeader(String title) {
    return Text(
      title,
      style:  TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color:appColor,
      ),
    );
  }

 Widget _topicsList(List<TopicCovered> topics) {
  if (topics.isEmpty) {
    return const Text("No topics available");
  }

  return Card(
    margin: const EdgeInsets.only(top: 8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    elevation: 2,
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: topics.map((topic) {
          final isFull =
              topic.coveredStatus.toLowerCase() == "full";

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey.shade100,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  isFull
                      ? Icons.check_circle
                      : Icons.pending_actions,
                  color:
                      isFull ? Colors.green : Colors.orange,
                  size: 22,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        topic.topicCovered,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isFull
                              ? Colors.green.shade100
                              : Colors.orange.shade100,
                          borderRadius:
                              BorderRadius.circular(20),
                        ),
                        child: Text(
                          topic.coveredStatus.toLowerCase() == "full" ? "Fully Covered" : "Partially Covered",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isFull
                                ? Colors.green.shade800
                                : Colors.orange.shade800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    ),
  );
}

  Widget _notesCard(String notes) {
    return Card(
      margin: const EdgeInsets.only(top: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
         session.attendanceRemarks ?? "No notes available",
          style: const TextStyle(fontSize: 15, height: 1.4),
        ),
      ),
    );
  }

  Widget _studentsList(List<String> students) {
    return Card(
      margin: const EdgeInsets.only(top: 8, bottom: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: students
              .map((name) => ListTile(
                    dense: true,
                    leading: const Icon(Icons.person, color: Colors.deepPurple),
                    title: Text(name),
                  ))
              .toList(),
        ),
      ),
    );
  }
}
