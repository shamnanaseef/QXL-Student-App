import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:qxlstudent/Models/loginResponse/userModel.dart';
import 'package:qxlstudent/Services/secure_storage_service.dart';
import 'package:qxlstudent/constants/api_client.dart';
import 'package:qxlstudent/constants/api_constants.dart';


class AuthService {
 // final String baseUrl = "https://demo.qxlacademy.net/apis";

  Future<LoginResponse> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConstants.loginApi),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data["success"] == true) {
        return LoginResponse.fromJson(data);
      } // Backend returned an error
    throw Exception(
      data["message"] ?? "Unable to login. Please try again.",
    );
      } on FormatException {
        throw Exception("Invalid response from server.");
      } on SocketException {
        throw Exception(
          "No internet connection. Please check your network.",
        );
      } catch (e) {
        // Preserve backend error messages
        if (e is Exception) rethrow;

        throw Exception(
          "Something went wrong. Please try again.",
        );
      }
  }

  // Refresh data

      Future<bool> refreshToken() async {
  final refreshToken =
      await SecureStorageService().getRefreshToken();

  if (refreshToken == null) {
    return false;
  }

  try {
    final response = await http.post(
      Uri.parse(ApiConstants.refreshApi), // Verify this URL
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "refresh_token": refreshToken,
      }),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      await SecureStorageService().saveToken(json["token"]);

      return true;
    }

    // Refresh failed
    await SecureStorageService().clearAll();
    return false;
  } catch (e) {
    return false;
  }
}


  // Get Dashboard Data

  Future<Map<String, dynamic>> fetchSiblingsData() async {

  final response = await ApiClient.instance.get(
  ApiConstants.getDashboard,
);
  try{
  final data = jsonDecode(response.body);
  

  if (response.statusCode == 200 && data["success"] == true) {
    return data;
  
  } else {
    throw Exception("Failed to fetch siblings data");
  }
  }
  catch(e,s){
    debugPrint("Dashboard error: $e");
    debugPrintStack(stackTrace: s);
  rethrow;
  }
}


//============== Delete Account ========================//

Future<void> deleteUserAccount() async {
  final token = await SecureStorageService().getToken();

  if (token == null || token.isEmpty) {
    throw Exception("Authentication token not found");
  }

  final response = await http.delete(
    Uri.parse(ApiConstants.deleteUser),
    headers: {
      "Authorization": "Bearer $token",
      "Content-Type": "application/json",
    },
  );

  debugPrint("Delete account status: ${response.statusCode}");
  debugPrint("Delete account response: ${response.body}");

  final data = jsonDecode(response.body);

  if (response.statusCode >= 200 &&
      response.statusCode < 300) {
    return;
  }

  throw Exception(
    data["message"] ?? "Failed to delete account",
  );
}

}
