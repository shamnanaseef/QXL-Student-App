
import 'package:qxlstudent/Models/loginResponse/sibling.dart';

class LoginResponse {
  final bool success;
  final String message;
  final String token;
  final String refreshToken;
  final User user;
  final List<Sibling> siblings;

  LoginResponse({
    required this.success,
    required this.message,
    required this.token,
    required this.refreshToken,
    required this.user,
    required this.siblings,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: json['token'] ?? '',
      refreshToken: json['refreshToken'],
      user: User.fromJson(json['user'] ?? {}),
      siblings: (json['siblings'] as List? ?? [])
          .map((e) => Sibling.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'token': token,
      'refreshToken':refreshToken,
      'user': user.toJson(),
      'siblings': siblings.map((e) => e.toJson()).toList(),
      
    };
}

}

class User {
  final int id;
  final String name;
  final String email;

  User({
    required this.id,
    required this.name,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }
}

