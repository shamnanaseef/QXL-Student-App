import 'package:flutter/material.dart';
import 'package:qxlstudent/Models/siblings_dashboard_model.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class StudentProfilePage extends StatelessWidget {
  final Siblings sibling;

  const StudentProfilePage({
    super.key,
    required this.sibling,
  });

  @override
  Widget build(BuildContext context) {
    final student = sibling.studentDetails;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [

          /// PERSONAL DETAILS
          _sectionCard(
            title: "PERSONAL DETAILS",
            children: [
              _infoRow("Name", student?.name ?? "-"),
              _infoRow("Class", student?.schoolClass ?? "-"),
              _infoRow("Email", student?.email ?? "-"),
              _infoRow("State", student?.state ?? "-"),
              _infoRow("Country", student?.country ?? "-"),

              _infoRow("Student ID", student?.id.toString() ?? "-"),
            ],
          ),

          const SizedBox(height: 16),

          /// ACADEMIC DETAILS
          _sectionCard(
            title: "ACADEMIC DETAILS",
            children: [
              _infoRow("Admission No", student?.studentAdmissionNo ?? "-"),
              _infoRow("School Class", student?.schoolClass ?? "-"),
              _infoRow("Student ID", student?.id.toString() ?? "-"),
            ],
          ),

          const SizedBox(height: 16),

          /// PARENT DETAILS
          _sectionCard(
            title: "PARENT DETAILS",
            children: [
              _infoRow("Father Name", student?.fatherName ?? "-"),
              _infoRow("Mother Name", student?.motherName ?? "-"),
              _infoRow("Parent Mobile", student?.parentMobNo ?? "-"),
            ],
          ),

        ],
      ),
    );
  }

  /// Premium Card
  Widget _sectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.2),
            blurRadius: 10,
            spreadRadius: 2,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: appColor,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 12),

          ...children,
        ],
      ),
    );
  }

  /// Info Row
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [

          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),

          Expanded(
            flex: 6,
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
