import 'package:flutter/material.dart';
import 'package:pharmacy_project/pages/Welcome_page.dart';
import 'package:pharmacy_project/pages/details_screen.dart';
import 'package:pharmacy_project/pages/home.dart';
import 'package:pharmacy_project/pages/login.dart';
import 'package:pharmacy_project/pages/register.dart';
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       theme: ThemeData(
        useMaterial3: false, ),
      debugShowCheckedModeBanner: false,
      
      home: WelcomePage(),
    );
  }
}