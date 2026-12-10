import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Models/loginResponse/userModel.dart';
import 'package:qxlstudent/Providers/dashboard_provider.dart';
import 'package:qxlstudent/Services/auth_service.dart';
import 'package:qxlstudent/Services/secure_storage_service.dart';


//

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final secureStorageProvider =
    Provider<SecureStorageService>((ref) => SecureStorageService());

final authProvider =
    NotifierProvider<AuthNotifier, AsyncValue<LoginResponse?>>(
        AuthNotifier.new);



        

class AuthNotifier extends Notifier<AsyncValue<LoginResponse?>> {
  @override
  AsyncValue<LoginResponse?> build() {
    return const AsyncValue.loading();
  }

  // ---------------- LOGIN ----------------

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();

    try {
      final response =
          await ref.read(authServiceProvider).login(email, password);

      // Save token
      await ref.read(secureStorageProvider).saveToken(response.token);

      // Save refresh Token
      await ref.read(secureStorageProvider).saveRefreshToken(response.refreshToken);

      // Save full login response
      await ref
          .read(secureStorageProvider)
          .saveUserData(jsonEncode(response.toJson()));

      //
      state = AsyncValue.data(response);

      // Save Siblings data to dashboard provider
      await ref.read(dashboardProvider).fetchDashboardData();

    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  // ---------------- AUTO LOGIN ----------------

  Future<bool> tryAutoLogin() async {
    try {
      final userJson = await ref.read(secureStorageProvider).getUserData();

      if (userJson == null) {
        state = const AsyncValue.data(null);
        return false;
      }

      final decoded = jsonDecode(userJson);

      final restoredUser = LoginResponse.fromJson(decoded);

     

      state = AsyncValue.data(restoredUser);

      // Fetch latest dashboard data
      //await ref.read(dashboardProvider).fetchDashboardData();

       try {
      await ref
          .read(dashboardProvider)
          .fetchDashboardData();
    } catch (_) {
      await logout();
      return false;
    }


      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  // ---------------- LOGOUT ----------------

  Future<void> logout() async {
    await ref.read(secureStorageProvider).clearAll();

    state = const AsyncValue.data(null);
  }


  // ------------------ DELETE USER -----------------
  
  Future<void> deleteAccount() async {
  try {
    await ref.read(authServiceProvider).deleteUserAccount();

    await ref.read(secureStorageProvider).clearAll();

    ref.invalidate(dashboardProvider);

    state = const AsyncValue.data(null);
  } catch (e, st) {
    throw Exception(e.toString());
  }
}
}
