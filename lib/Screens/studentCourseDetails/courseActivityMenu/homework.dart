import 'package:flutter/material.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class Homework extends StatelessWidget {
  const Homework({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Homework"),
       
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 4,
          itemBuilder: (context, index) {
            return _homeworkCard(
              context,
              courseName: "Mathematics",
              topic: "Algebra – Linear Equations",
              description: "Solve the given set of linear equations and upload your steps.",
              date: "Due: 20 Nov 2025",
            );
          },
        ),
      ),
    );
  }

  Widget _homeworkCard(
    BuildContext context, {
    required String courseName,
    required String topic,
    required String description,
    required String date,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔵 Course Tag
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: appColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              courseName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // 📌 Topic
          Text(
            topic,
            style: const TextStyle(
              fontSize: 16,
              //fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 8),

          // 📝 Description
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 14),
          // 📅 Date 

           Text(
                date,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),

             const SizedBox(height: 14),

          // Download button
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Spacer(),
              InkWell(
                onTap: () {
                  // TODO: Add download logic
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.cloud_download_rounded, color: Colors.indigo),
                      SizedBox(width: 6),
                      Text(
                        "Attachments",
                        style: TextStyle(
                          color: Colors.indigo,
                          fontWeight: FontWeight.w300,
                          fontSize: 12
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 14,),
          Divider(
            thickness: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Spacer(),
              InkWell(
                onTap: () {
                  // TODO: Add download logic
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.cloud_upload_rounded, color: Colors.indigo),
                      SizedBox(width: 6),
                      Text(
                        "Upload",
                        style: TextStyle(
                          color: Colors.indigo,
                          fontWeight: FontWeight.w300,
                          fontSize: 12
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),

        ],
      ),
    );
  }
}
