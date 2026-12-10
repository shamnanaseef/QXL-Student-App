
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qxlstudent/Screens/sessions/upcoming_session_details.dart';
import 'package:qxlstudent/constants/date_time_functions.dart';
import 'package:qxlstudent/constants/textstyle.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Providers/session_provider.dart';


class UpcomingSessionList extends ConsumerWidget {
  final int classroomId;

  const UpcomingSessionList({super.key, required this.classroomId});

  

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionAsync = ref.watch(sessionProvider(classroomId));

    return sessionAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),

      error: (error, stack) => Center(child: Text("Error: $error")),

      data: (sessionResponse) {
        final sessions = sessionResponse.upcomingSessions.sessions;

        if (sessions.isEmpty) {
          return const Center(child: Text("No upcoming sessions"));
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Text(
                "Upcoming Sessions",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: sessions.length,
               

                itemBuilder: (ctx, index) {
                  final session = sessions[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UpcomingSessionDetails(session:session),
                        ),
                      );
                    },

                    child: Card(
                      elevation: 0,
                      color: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: cardBorder),
                      ),

                      clipBehavior: Clip.antiAlias,

                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 0,
                          top: 5,
                          right: 2,
                          bottom: 5,
                        ),

                        child: ListTile(
                          title: Text(
                            "Session ${session.serialNo}",
                            style: Textstyle.headline,
                          ),
                          
                        
                          subtitle: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: session.syllabusList.map((syllabus) {
        return Text(
          syllabus.syllabusTextname ?? "No Subject",
          style: Textstyle.discription,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        );
      }).toList(),
    ),

    const SizedBox(height: 8),

    Row(
      children: [
        const Icon(
          Icons.calendar_today,
          size: 14,
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            formatDate(session.date),
            style: Textstyle.discription,
          ),
        ),
        const SizedBox(width: 12),
        const Icon(
          Icons.access_time,
          size: 14,
        ),
        const SizedBox(width: 6),
        Text(
          formatTime(session.fromTime),
          style: Textstyle.discription,
        ),
      ],
    ),
  ],
),
                          
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}


// class UpcomingSessionList extends StatelessWidget {
//   final int classroomId;
//   const UpcomingSessionList({super.key, required this.classroomId});

//   @override
//   Widget build(BuildContext context) {

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(6.0),
//           child: Text(
//             "Upcoming Sessions",
//             style: Theme.of(context).textTheme.bodyMedium,
//           ),
//         ),

//         SizedBox(height: 15),

//         Expanded(
//           child: ListView.builder(
//             scrollDirection: Axis.vertical,
//             itemCount: 7,
//             itemBuilder: (ctx, index) {
//               return GestureDetector(
//                 onTap: () {
//                   Navigator.push(context, MaterialPageRoute(builder: (context)=>UpcomingSessionDetails()));
//                 },
//                 child: Card(
//                   elevation: 0,
//                   color: Colors.white,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                     side: BorderSide(color: cardBorder),
//                   ),
//                   clipBehavior: Clip.antiAlias,
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                       left: 0,
//                       top: 5,
//                       right: 2,
//                       bottom: 5,
//                     ),
//                     child: SizedBox(
//                       height: 84,
//                       child: ListTile(
                       
//                         title: Text(
//                           'Session Title $index',
//                           style: Textstyle.headline,
//                         ),
//                         subtitle: const Text(
//                           'Nov 25,09.00 pm ',
//                           style: Textstyle.discription,
//                         ),
//                         trailing: IconButton(
//                           onPressed: () {},
//                           icon: Icon(Icons.shield_outlined, color: appColor),
                          
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }



