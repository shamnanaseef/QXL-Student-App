class StudentDetails {
  final int id;
  final String name;
  final String? email;
  final String schoolClass;
  final String? country;
  final String state;

  
  final String? admissionNo;
  final String? studentAdmissionNo;

  final String? fatherName;
  final String? motherName;
  final String? parentMobNo;

  StudentDetails({
    required this.id,
    required this.name,
    this.email,
    required this.schoolClass,
    this.country,
    required this.state,
    

    
    this.admissionNo,
    this.studentAdmissionNo,

    this.fatherName,
    this.motherName,
    this.parentMobNo,

  });

  factory StudentDetails.fromJson(Map<String, dynamic> json) {
    return StudentDetails(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'],
      schoolClass: json['school_class'] ?? '',
      country: json['country'],
      state: json['state'] ?? '',
      admissionNo: json['admission_no'],
      studentAdmissionNo: json['student_admission_no'],
      fatherName: json['father_name'] ?? '',
      motherName: json['mother_name'],
      parentMobNo: json['parent_mob_no'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'school_class': schoolClass,
      'country': country,
      'state': state,
      'admission_no': admissionNo,
      'student_admission_no': studentAdmissionNo,
      'father_name': fatherName,
      'mother_name': motherName,
      'parent_mob_no': parentMobNo,
    };
}
}
