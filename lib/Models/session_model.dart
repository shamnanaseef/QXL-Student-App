class SessionResponse {
  final int classroomId;
  final int totalSessions;
  final SessionGroup previousSessions;
  final SessionGroup upcomingSessions;
  final SessionGroup cancelledAndExpired;

  SessionResponse({
    required this.classroomId,
    required this.totalSessions,
    required this.previousSessions,
    required this.upcomingSessions,
    required this.cancelledAndExpired,
  });

  factory SessionResponse.fromJson(Map<String, dynamic> json) {
    return SessionResponse(
      classroomId: json['classroom_id'] ?? 0,
      totalSessions: json['totalSessions'] ?? 0,
      previousSessions: SessionGroup.fromJson(json['previousSessions']),
      upcomingSessions: SessionGroup.fromJson(json['upcomingSessions']),
      cancelledAndExpired:
          SessionGroup.fromJson(json['cancelledAndExpired']),
    );
  }
}

class SessionGroup {
  final int count;
  final List<Session> sessions;

  SessionGroup({
    required this.count,
    required this.sessions,
  });

  factory SessionGroup.fromJson(Map<String, dynamic> json) {
    return SessionGroup(
      count: json['count'] ?? 0,
      sessions:
          (json['sessions'] as List?)
              ?.map((e) => Session.fromJson(e))
              .toList() ?? [],
    );
  }
}

class Session {
  final int id;
  final String date;
  final String fromTime;
  final String toTime;
  final String? attendanceStatus;
  final String? attendanceRemarks;
  final String? link;
  final String status;
  final int? serialNo;
  final String? startTime;
  final String? endTime;
  final String? topic;

  final List<SessionSyllabus> syllabusList;
  final List<TopicCovered> topicsCovered;

  Session({
    required this.id,
    required this.date,
    required this.fromTime,
    required this.toTime,
    this.attendanceStatus,
    this.attendanceRemarks,
    this.link,
    required this.status,
    required this.serialNo,
    this.startTime,
    this.endTime,
    this.topic,
    required this.syllabusList,
    required this.topicsCovered,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      id: json['id'],
      date: json['date'],
      fromTime: json['from_time'],
      toTime: json['to_time'],
      attendanceStatus: json['attendance_status'],
      attendanceRemarks: json['attendance_remarks'],
      link: json['session_link'],
      status: json['session_status'],
      serialNo: json['session_srl_no'],
      startTime: json['session_start_time'],
      endTime: json['session_end_time'],
      topic: json['topics_remarks'],

      syllabusList:
    (json['session_syllabus'] as List?)
        ?.map((e) => SessionSyllabus.fromJson(e))
        .toList() ??
    [],

     topicsCovered:
        (json['topicsCovered'] as List?)
            ?.map((e) => TopicCovered.fromJson(e))
            .toList() ?? [],
    );
  }
}

class SessionSyllabus {


  final String? syllabusTextname;
  final String? unitTitle;
  final String chapterTitle;
  final String? chapterDescription;
  final String? addlRemarks;




  SessionSyllabus({this.syllabusTextname, this.unitTitle, this.chapterDescription, 
    required this.chapterTitle,
    this.addlRemarks,
  });

  factory SessionSyllabus.fromJson(Map<String, dynamic> json) {

    return SessionSyllabus(

      chapterTitle: json['chapter_title'] ?? "",
      unitTitle: json['unit_title'] ?? "",
      chapterDescription: json['chapter_description'] ?? "",
      syllabusTextname: json['syllabus_text_name'] ?? "",
      addlRemarks: json['addl_remarks'],

    );
  }
}

class TopicCovered {
  final int id;
  final String topicCovered;
  final String coveredStatus;

  TopicCovered({
    required this.id,
    required this.topicCovered,
    required this.coveredStatus,
  });

  factory TopicCovered.fromJson(Map<String, dynamic> json) {
    return TopicCovered(
      id: json['id'] ?? 0,
      topicCovered: json['topic_covered'] ?? "",
      coveredStatus: json['covered_status'] ?? "",
    );
  }
}



