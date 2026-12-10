import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/app.dart';
import 'package:qxlstudent/config/app_config.dart';

void main() {
   WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Color(0xFFF5F5FA),
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarContrastEnforced: false,
    ),
  );
  
   AppConfig.setFlavor('qxl_madrassa');
 
  
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}