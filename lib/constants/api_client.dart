import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:qxlstudent/Services/auth_service.dart';
import 'package:qxlstudent/Services/secure_storage_service.dart';


class ApiClient {
  ApiClient._();

  static final ApiClient instance = ApiClient._();

  final SecureStorageService storage = SecureStorageService();
  final AuthService authService = AuthService();

  // GET

  Future<http.Response> get(
    String url, {
    Map<String, String>? headers,
  }) async {
    String? token = await storage.getToken();

    Map<String, String> requestHeaders = {
      "Authorization": "Bearer $token",
      "Content-Type": "application/json",
      ...?headers,
    };

    var response = await http.get(
      Uri.parse(url),
      headers: requestHeaders,
    );

    if (response.statusCode == 401) {
      final refreshed = await authService.refreshToken();

      if (refreshed) {
        token = await storage.getToken();

        requestHeaders["Authorization"] = "Bearer $token";

        response = await http.get(
          Uri.parse(url),
          headers: requestHeaders,
        );
      }
    }

    return response;
  }


  // POST

  Future<http.Response> post(
    String url, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    String? token = await storage.getToken();

    Map<String, String> requestHeaders = {
      "Authorization": "Bearer $token",
      "Content-Type": "application/json",
      ...?headers,
    };

    var response = await http.post(
      Uri.parse(url),
      headers: requestHeaders,
      body: body == null ? null : jsonEncode(body),
    );

    if (response.statusCode == 401) {
      final refreshed = await authService.refreshToken();

      if (refreshed) {
        token = await storage.getToken();

        requestHeaders["Authorization"] = "Bearer $token";

        response = await http.post(
          Uri.parse(url),
          headers: requestHeaders,
          body: body == null ? null : jsonEncode(body),
        );
      }
    }

    return response;
  }
}