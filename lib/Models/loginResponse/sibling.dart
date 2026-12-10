import 'student_details.dart';
import 'classroom.dart';

class Sibling {
  final int studentId;
  final String profileImage;
  final StudentDetails studentDetails;
  final List<Classroom> classrooms;

  Sibling( {
    required this.studentId,
    required this.studentDetails,
    required this.classrooms,
    required this.profileImage,
  });

  factory Sibling.fromJson(Map<String, dynamic> json) {
    return Sibling(
      studentId: json['student_id'] ?? 0,
      studentDetails:
          StudentDetails.fromJson(json['student_details'] ?? {}),
      profileImage: json['profile_image'] ?? "",
      classrooms: (json['classrooms'] as List? ?? [])
          .map((e) => Classroom.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'student_id': studentId,
      'student_details': studentDetails.toJson(),
      'profile_image': profileImage,
      'classrooms': classrooms.map((e) => e.toJson()).toList(),
    };
}
}
