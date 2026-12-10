class CourseSubject {
  final Subject subject;

  CourseSubject({
    required this.subject,
  });

  factory CourseSubject.fromJson(Map<String, dynamic> json) {
    return CourseSubject(
      subject: Subject.fromJson(json['subject'] ?? {}),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'subject': subject.toJson(),
    };
  }
}

class Subject {
  final int id;
  final String name;

  Subject({
    required this.id,
    required this.name,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'] ?? 0,
      name: json['subject_name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject_name': name,
    };
}
}
