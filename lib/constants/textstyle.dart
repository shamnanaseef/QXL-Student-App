import 'package:flutter/material.dart';

final Color appColor = Color(0xFF2a275b);
const Color primaryColor = Color(0xFF302A78);

final Color iconColor = Colors.white;
final Color cardColor = Color(0xFFF5F5FA);
final Color cardBorder = Color.fromARGB(255, 170, 197, 221);

final Color dividerColor =  const Color(0xFFB3B3C6);

final String Url = "https://qxlacademy.net";



class Textstyle {
  static const TextStyle appBarTitle = TextStyle(
    fontFamily: 'Poppins',
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 18,
  );

  static const TextStyle appBarSubTitle = TextStyle(
    fontFamily: 'Poppins',
    color: Colors.white,
    fontWeight: FontWeight.w200,
    fontSize: 14,
  );

  static TextStyle courseTitle = TextStyle(
    color: appColor,
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );

  static TextStyle headline = TextStyle(
    fontFamily: 'Poppins',
    color: appColor,
    fontSize: 18,
    // height: 0.5,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle discription = TextStyle(
    fontFamily: 'Poppins',
    color: Colors.black,
    fontSize: 14,
    // height: 0.5,
    fontWeight: FontWeight.w300,
  );

  static const TextStyle sessionSubtitle = TextStyle(
    color: Colors.white,
    fontSize: 16.0,
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
  );

  static const TextStyle progressHeader = TextStyle(
    fontFamily: 'Poppins',
    color: Colors.white,
    fontSize: 14,
    height: 0.5,
    fontWeight: FontWeight.w600,
  );
}
