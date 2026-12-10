// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:qxlstudent/Providers/auth_state_provider.dart';
// import 'package:qxlstudent/Screens/login_page.dart';
// import 'package:qxlstudent/Widgets/custom_bottomnav.dart';


// class AuthGate extends ConsumerWidget {
//   const AuthGate({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final authState = ref.watch(authStateProvider);

//     return authState.when(
//       data: (isLoggedIn) {
//         if (isLoggedIn) {
//           return const CustomBottomNavExample();
//         } else {
//           return const LoginPage();
//         }
//       },
//       loading: () => const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       ),
//       error: (e, _) => const LoginPage(),
//     );
//   }
// }
