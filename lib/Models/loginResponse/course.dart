class Course {
  final int id;
  final String title;
  final String shortDescription;
  final String courseImage;

  Course({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.courseImage,
  });



  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? 0,
      title: json['course_title'] ?? '',
      shortDescription: json['short_description'] ?? '',
       courseImage: json['course_image']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'course_title': title,
      'short_description': shortDescription,
      'course_image': courseImage,
    };
  }
}
