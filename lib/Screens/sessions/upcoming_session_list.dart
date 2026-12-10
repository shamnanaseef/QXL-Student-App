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
    const Color primaryColor = Color(0xFF302A78);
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
  margin: const EdgeInsets.only(bottom: 12),
  color: Colors.white,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
    side: BorderSide(
      color: cardBorder,
      width: 1,
    ),
  ),
  clipBehavior: Clip.antiAlias,
  child: IntrinsicHeight(
    child: Row(
      children: [
        // Left colored line
        Container(
          width: 5,
          decoration: BoxDecoration(
            color: primaryColor,
          ),
        ),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              14,
              14,
              12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // -----------------------------
                // Session title + arrow
                // -----------------------------
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Session ${session.serialNo}",
                        style: Textstyle.headline.copyWith(
                          color: primaryColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    const Spacer(),

                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 18,
                      color: primaryColor,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // -----------------------------
                // Syllabus
                // -----------------------------
                ...session.syllabusList.map(
                  (syllabus) {
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: 3,
                      ),
                      child: Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.menu_book_outlined,
                            size: 18,
                            color: primaryColor
                                .withOpacity(0.75),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              syllabus.syllabusTextname ??
                                  "No Subject",
                              style: Textstyle.discription.copyWith(
                                fontSize: 15,
                                color: Colors.black87,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 10),

                // -----------------------------
                // Date + Time
                // -----------------------------
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 17,
                        color: primaryColor,
                      ),

                      const SizedBox(width: 8),

                      Flexible(
                        child: Text(
                          formatDate(session.date),
                          style: Textstyle.discription.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Container(
                        width: 1,
                        height: 20,
                        color: primaryColor.withOpacity(0.25),
                      ),

                      const SizedBox(width: 12),

                      Icon(
                        Icons.access_time_outlined,
                        size: 18,
                        color: primaryColor,
                      ),

                      const SizedBox(width: 7),

                      Text(
                        formatTime(session.fromTime),
                        style: Textstyle.discription.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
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
