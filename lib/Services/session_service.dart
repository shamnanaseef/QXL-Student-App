import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:qxlstudent/Models/session_model.dart';
import 'package:qxlstudent/Services/auth_service.dart';
import 'package:qxlstudent/Services/secure_storage_service.dart';
import 'package:qxlstudent/constants/api_constants.dart';

class SessionService {
  
  final AuthService authService;

  SessionService(this.authService);

  Future<SessionResponse> fetchSessions(int classroomId) async {
    try {
      final token = await SecureStorageService().getToken();
      if (token == null) {
        throw Exception("Token not found. User might not be authenticated.");
      }
      final response = await http.get(
        Uri.parse(ApiConstants.getSessions(classroomId)),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );
      
      
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        return SessionResponse.fromJson(jsonData);
      } else {
        throw Exception("Failed to fetch sessions: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Failed to load sessions: $e");
    }
  }
}
