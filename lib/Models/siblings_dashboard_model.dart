class SiblingsResponse {
  final bool success;
  final List<Siblings> siblings;

  SiblingsResponse({
    required this.success,
    required this.siblings,
  });

  factory SiblingsResponse.fromJson(Map<String, dynamic> json) {
    return SiblingsResponse(
      success: json['success'],
      siblings: (json['siblings'] as List? ?? [])
    .map((e) => Siblings.fromJson(e))
    .toList(),
    );
  }
}

class Siblings {
  final int studentId;
  final SiblingsStudentDetails? studentDetails;
  final String profileImage;
  final List<SiblingsClassroom> classrooms;

  Siblings({
    required this.studentId,
    this.studentDetails,
    required this.profileImage,
    required this.classrooms,
  });

  factory Siblings.fromJson(Map<String, dynamic> json) {
    return Siblings(
      studentId: json['student_id'],
      studentDetails: json['student_details'] != null
          ? SiblingsStudentDetails.fromJson(
              json['student_details'] as Map<String, dynamic>)
          : null,

      profileImage: json['profile_image']?.toString() ?? '',
       classrooms: (json['classrooms'] as List? ?? [])
        .map((e) => SiblingsClassroom.fromJson(e))
         .toList(),
    );
  }
}

class SiblingsStudentDetails {
  final int id;
  final String name;
  final String mobile;
  final String? admissionNo;
  final String? studentAdmissionNo;
  final String email;
  final String location;
  final String state;
  final String country;
  final String schoolClass;
  final String fatherName;
  final String motherName;
  final String district;
   final String? parentMobNo;


  SiblingsStudentDetails({
    required this.id,
    required this.name,
    required this.mobile,
    this.admissionNo,
    this.studentAdmissionNo,
    required this.email,
    required this.location,
    required this.state,
    required this.country,
    required this.schoolClass,
    required this.fatherName,
    required this.motherName,
    required this.district,
    this.parentMobNo,

  });

  factory SiblingsStudentDetails.fromJson(Map<String, dynamic> json) {
    return SiblingsStudentDetails(
      id: json['id'],
      name: json['name'] ?? '',
      mobile: json['mobile'] ?? '',
      admissionNo: json['admission_no']?.toString(),
      studentAdmissionNo: json['student_admission_no']?.toString(),
      email: json['email'] ?? '',
      location: json['location'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      schoolClass: json['school_class'] ?? '',
      fatherName: json['father_name'] ?? '',
      motherName: json['mother_name'] ?? '',
      district: json['district'] ?? '',
      parentMobNo: json['parent_mob_no'],
    );
  }
}

class SiblingsClassroom {
  final int id;
  final int classroomSessions;
  final int? classroomSessionsCompleted;
  final int sessionDuration;
  final bool isActive;

  final SiblingsCourse? course;
  final SiblingsInstitute? institute;
  final SiblingsCourseSubject? courseSubject;

  SiblingsClassroom({
    required this.id,
    required this.classroomSessions,
    this.classroomSessionsCompleted,
    required this.sessionDuration,
    required this.isActive,
    this.course,
    this.institute,
    this.courseSubject,
  });

  factory SiblingsClassroom.fromJson(Map<String, dynamic> json) {
    return SiblingsClassroom(
      id: json['id'] ?? 0,
      classroomSessions: json['classroom_sessions'] ?? 0,
      classroomSessionsCompleted: json['classroom_sessions_completed'],
      sessionDuration: json['session_duration'] ?? 0,
      isActive: json['is_Active'] ?? false,
      course: json['course'] != null
          ? SiblingsCourse.fromJson(json['course'] as Map<String, dynamic>)
          : null,
      institute: json['institute'] != null
          ? SiblingsInstitute.fromJson(json['institute'] as Map<String, dynamic>)
          : null,
      courseSubject: json['studentCourseSubject'] != null
          ? SiblingsCourseSubject.fromJson(
              json['studentCourseSubject'] as Map<String, dynamic>)
          : null,
    );
  }
}

class SiblingsCourse {
  final int id;
  final String title;
  final String shortDescription;
  final String courseImage;

  final SiblingsTutor? tutor; 

  SiblingsCourse({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.courseImage,
    this.tutor,
  });



  factory SiblingsCourse.fromJson(Map<String, dynamic> json) {
    return SiblingsCourse(
      id: json['id'] ?? 0,
      title: json['course_title'] ?? '',
      shortDescription: json['short_description'] ?? '',
      courseImage: json['course_image']?.toString() ?? '',
      tutor: json['tutor_details'] != null
          ? SiblingsTutor.fromJson(json['tutor_details'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'course_title': title,
      'short_description': shortDescription,
      'course_image': courseImage,
      'tutor_details': tutor?.toJson(),
    };
  }
}


class SiblingsTutor {
  final int id;
  final String name;
  final String slug;
  final String qualification;
  final String email;
  final String mobileNo;
  final String type;
  final bool isInstitute;
  final bool isHighlighted;

  SiblingsTutor({
    required this.id,
    required this.name,
    required this.slug,
    required this.qualification,
    required this.email,
    required this.mobileNo,
    required this.type,
    required this.isInstitute,
    required this.isHighlighted,
  });

  factory SiblingsTutor.fromJson(Map<String, dynamic> json) {
    return SiblingsTutor(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      qualification: json['qualification'] ?? '',
      email: json['email'] ?? '',
      mobileNo: json['mobile_no'] ?? '',
      type: json['type'] ?? '',
      isInstitute: json['isInstitute'] ?? false,
      isHighlighted: json['isHighlighted'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'qualification': qualification,
      'email': email,
      'mobile_no': mobileNo,
      'type': type,
      'isInstitute': isInstitute,
      'isHighlighted': isHighlighted,
    };
  }
}

class SiblingsInstitute {
  final int id;
  final String name;
  final String displayName;

  SiblingsInstitute({
    required this.id,
    required this.name,
    required this.displayName,
  });

  factory SiblingsInstitute.fromJson(Map<String, dynamic> json) {
    return SiblingsInstitute(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      displayName: json['display_name'] ?? '',
    );
  }
}

class SiblingsCourseSubject {
  final int id;
  final SiblingsSubject? subject;

  SiblingsCourseSubject({
    required this.id,
     this.subject,
  });

  factory SiblingsCourseSubject.fromJson(Map<String, dynamic> json) {
    return SiblingsCourseSubject(
      id: json['id'] ?? 0,
      subject: json['subject'] != null
          ? SiblingsSubject.fromJson(json['subject'])
          : null,
    );
  }
}

class SiblingsSubject {
  final int id;
  final String subjectName;

  SiblingsSubject({
    required this.id,
    required this.subjectName,
  });

  factory SiblingsSubject.fromJson(Map<String, dynamic> json) {
    return SiblingsSubject(
      id: json['id'] ?? 0,
      subjectName: json['subject_name'] ?? '',
    );
  }
}