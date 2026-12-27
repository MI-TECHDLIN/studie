import 'package:flutter/material.dart';
import 'package:studie/screens/auth/login_screen.dart';
import 'package:studie/screens/auth/signup_screen.dart';
import 'package:studie/screens/home/components/navbar.dart';
import 'package:studie/screens/splash/splashscreen.dart';

void main() {
  runApp(studie());
}

class studie extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LoginScreen());
  }
}
