import 'package:flutter/material.dart';
import 'package:qxlstudent/constants/date_time_functions.dart';
import 'package:qxlstudent/constants/icon_box.dart';
import 'package:qxlstudent/constants/textstyle.dart';
import 'package:url_launcher/url_launcher.dart';

class UpcomingSessionDetails extends StatelessWidget {
  final session;
  const UpcomingSessionDetails({super.key, this.session});

  

  Future<void> openClassLink(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication, // opens browser/app
    )) {
      throw 'Could not launch $url';
    }
  }
  
  
  @override
  Widget build(BuildContext context) {
     const Color primaryColor = Color(0xFF302A78);

    final screenWidth = MediaQuery.of(context).size.width;

    final textSize = screenWidth < 360
        ? 13.0
        : screenWidth < 600
            ? 14.0
            : 16.0;

    final subjectSize = screenWidth < 360 ? 13.0 : 14.0;
final unitSize = screenWidth < 360 ? 13.0 : 14.0;
final chapterSize = screenWidth < 360 ? 12.0 : 13.0;


    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(15.0),
          ),
          child: AppBar(
            title: RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                text: "Upcoming Session",
                style: Textstyle.appBarTitle,
                children: <TextSpan>[
                  TextSpan(
                    text: "\nSession ${session.serialNo.toString()}",
                    style: Textstyle.appBarSubTitle,
                  ),
                ],
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconBox(icon: Icons.more_vert_outlined),
              ),
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              color: appColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        'Session ${session.serialNo.toString()}',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          formatDate(session.date),
                          style: Textstyle.sessionSubtitle,
                        ),
                        Text(
                          calculateDuration(session.fromTime!, session.toTime!),
                          style: Textstyle.sessionSubtitle,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Divider(
              color: dividerColor,
              thickness: 1.0,
              indent: 10,
              endIndent: 10,
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {
               // print(session.link);
                if (session.link != null && session.link!.isNotEmpty) {
                  openClassLink(session.link!);
                } else {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("No link available")));
                }
              },
              icon: Icon(Icons.login_outlined),
              label: Text("JOIN"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
            SizedBox(height: 10),
            Divider(
              color: dividerColor,
              thickness: 1.0,
              indent: 10,
              endIndent: 10,
            ),
            Text(
              "Session Details",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: 10),
         Expanded(
  child: ListView(
    children: [
      // Session title
      // Text(
      //   'Session ${session.serialNo}',
      //   style: Textstyle.headline.copyWith(
      //     fontSize: screenWidth < 360 ? 15 : 17,
      //     fontWeight: FontWeight.w600,
      //   ),
      // ),

      const SizedBox(height: 10),

      // One card for each syllabus object
      ...session.syllabusList.map(
        (syllabus) {
          return Card(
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
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      children: [

                      Container(
                        width: 58,
                        height: 58,

                        decoration: BoxDecoration(
                          color:
                              primaryColor.withOpacity(
                            0.10,
                          ),

                          shape: BoxShape.circle,
                        ),

                        child: Container(
                          margin:
                              const EdgeInsets.all(8),

                          decoration:
                              BoxDecoration(
                            color: 
                            primaryColor,
                            shape: BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons
                                .menu_book_rounded,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Subject
                            Text(
                             syllabus.syllabusTextname ?? "No Subject",
                              style: Textstyle.discription.copyWith(
                                fontSize: subjectSize,
                                fontWeight: FontWeight.w600,
                              ),
                              softWrap: true,
                            ),
                                          
                            const SizedBox(height: 5),
                                          
                            // Unit
                            Text(
                              syllabus.unitTitle ?? 'No Unit',
                              style: Textstyle.discription.copyWith(
                                fontSize: unitSize,
                                fontWeight: FontWeight.w500,
                              ),
                              softWrap: true,
                            ),
                                          const SizedBox(height: 5),
                            // Chapter
                            Text(
                              syllabus.chapterTitle ?? 'No Chapter',
                              style: Textstyle.discription.copyWith(
                                fontSize: chapterSize,
                              ),
                              softWrap: true,
                            ),
                            // Remarks - only if available
                              if (syllabus.addlRemarks != null &&
                                          syllabus.addlRemarks!.isNotEmpty) ...[
                                const SizedBox(height: 5),
                                Text(
                                          'Remarks: ${syllabus.addlRemarks}',
                                          style: Textstyle.discription.copyWith(
                        fontSize: chapterSize,
                                          ),
                                          softWrap: true,
                                ),
                                          ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ],
  ),
)
          ],
        ),
      ),
    );
  }
}
