import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Models/session_model.dart';
import 'package:qxlstudent/Providers/auth_provider.dart';
import 'package:qxlstudent/Services/session_service.dart';


/// SessionService provider
final sessionServiceProvider = Provider<SessionService>((ref) {

  final authService = ref.read(authServiceProvider);

  return SessionService(authService);

});


/// Session Provider using classroomId
final sessionProvider =
    FutureProvider.family<SessionResponse, int>((ref, classroomId) {

  return ref
      .read(sessionServiceProvider)
      .fetchSessions(classroomId);

});
