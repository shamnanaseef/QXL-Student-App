import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Providers/auth_Provider.dart';
import 'package:qxlstudent/Screens/authentication/login_page.dart';
import 'package:qxlstudent/Widgets/custom_bottomnav.dart';


class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
  final isLoggedIn =
      await ref.read(authProvider.notifier)
          .tryAutoLogin();

  if (isLoggedIn) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
          builder: (_) =>
              const CustomBottomNavExample()),
    );
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
          builder: (_) =>
              const LoginPage()),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}