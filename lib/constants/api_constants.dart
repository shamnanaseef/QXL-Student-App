class ApiConstants {

  static const String baseUrl = "https://demo.qxlacademy.net/apis";

  // ====== login

  static const String loginApi = "$baseUrl/mobile/parentLoginWithSiblingClassrooms";

  // ========= Refresh Token
  static const String refreshApi = "$baseUrl/auth/refresh";

  // ========== Get Dashboard Data
  static const String getDashboard = "$baseUrl/mobile/getSiblingClassrooms";

  // ========= Delete User
  static const String deleteUser = "$baseUrl/auth/deleteUserAccount";

  // ========= Get Sessions
  static String getSessions (int classroomId) => "$baseUrl/mobile/getSessionsScheduledForMobile/$classroomId";
}