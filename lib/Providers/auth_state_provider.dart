// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:qxlstudent/Services/auth_service.dart';
// import 'auth_provider.dart'; // if authServiceProvider is there

// class AuthStateNotifier extends AsyncNotifier<bool> {

//   @override
//   Future<bool> build() async {
//     final token = await ref.read(authServiceProvider).getToken();
//     return token != null && token.isNotEmpty;
//   }

//   Future<void> checkAuth() async {
//     state = const AsyncLoading();
//     final token = await ref.read(authServiceProvider).getToken();
//     state = AsyncData(token != null && token.isNotEmpty);
//   }

//   Future<void> setLoggedIn() async {
//     state = const AsyncData(true);
//   }

//   Future<void> setLoggedOut() async {
//     state = const AsyncData(false);
//   }
// }

// final authStateProvider =
//     AsyncNotifierProvider<AuthStateNotifier, bool>(
//         AuthStateNotifier.new);
