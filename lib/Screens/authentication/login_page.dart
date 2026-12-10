import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Providers/auth_Provider.dart';
import 'package:qxlstudent/Widgets/custom_bottomnav.dart';
import 'package:qxlstudent/config/app_config.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String? errorMessage;

    @override
    void dispose() {
      emailController.dispose();
      passwordController.dispose();
      super.dispose();
    }

  //   Future<void> handleLogin() async {
  //     final email = emailController.text.trim();
  //     final password = passwordController.text.trim();

  //     if (email.isEmpty || password.isEmpty) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Please fill in both fields')),
  //     );
  //     return;
  //   }

  //   // trigger login
  //   await ref.read(loginStateProvider.notifier).logIn(email, password);
  //  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    ref.listen(authProvider, (previous, next) {
      next.whenOrNull(
        data: (data) {
          if (data != null) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const CustomBottomNavExample(),
              ),
            );
          }
        },
        error: (error, stackTrace) {
          setState(() {
            errorMessage = error.toString().replaceFirst("Exception: ", "");
          });
        },
      );
    });

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             const SizedBox(
                    height:160,
                  ),
                  Center(
                  child: Image.asset( AppConfig.logoPath,
                    height: 60,
                    width: 60,),
        
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: Text(
                      "Welcome To ${AppConfig.appName}",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: appColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  if (errorMessage != null) ...[
                        const SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF5F5),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red.shade300),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Colors.red,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  errorMessage!,
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                  const SizedBox(
                    height: 30,
                  ),


                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text('Email Address',style: TextStyle(color: appColor,fontSize: 12,fontWeight: FontWeight.w300),),
                  ),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: 'Enter Username',
                      hintStyle: TextStyle(fontSize: 10,fontWeight: FontWeight.w300,color: appColor),
                      prefixIcon: Icon(Icons.email_outlined,color: appColor,),
                      filled: true,
                      fillColor: Color.fromRGBO(217, 217, 217, 0.25),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0x1A000000),
                        ),
                        borderRadius: BorderRadius.circular(8)
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0x1A000000),
                        ),
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                  ),



                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text('Password',style: TextStyle(color: appColor,fontSize: 12,fontWeight: FontWeight.w300),),
                  ),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Enter Password',
                      hintStyle: TextStyle(fontSize: 12,fontWeight: FontWeight.w300,color: appColor),
                      prefixIcon: Icon(Icons.lock_outline,color: appColor,),
                      filled: true,
                      fillColor: Color.fromRGBO(217, 217, 217, 0.25),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0x1A000000),
                        ),
                        borderRadius: BorderRadius.circular(8)
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0x1A000000),
                        ),
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                  ),

                  SizedBox(height: 30,),
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                       onPressed: authState.isLoading
                      ? null
                      : () {
                        setState(() {
                            errorMessage = null;
                          });
                          ref.read(authProvider.notifier)
                              .login(
                                emailController.text.trim(),
                                passwordController.text.trim(),
                              );
                        },
                  child: authState.isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text("LOG IN"),
                  ),
                  )


          ],
        ),),
      ),
    );
  }
}