import 'course.dart';
import 'institute.dart';
import 'subject.dart';

class Classroom {
  final int id;
  final Course course;
  final Institute institute;
  final CourseSubject courseSubject;

  Classroom({
    required this.id,
    required this.course,
    required this.institute,
    required this.courseSubject,
  });

  factory Classroom.fromJson(Map<String, dynamic> json) {
    return Classroom(
      id: json['id'] ?? 0,
      course: Course.fromJson(json['course'] ?? {}),
      institute: Institute.fromJson(json['institute'] ?? {}),
      courseSubject:
          CourseSubject.fromJson(json['courseSubject'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'course': course.toJson(),
      'institute': institute.toJson(),
      'courseSubject': courseSubject.toJson(),
    };
  }
}
