import 'package:flutter/material.dart';
import 'package:studie/screens/auth/components/reusable_form.dart';

class LoginScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        leadingWidth: 80,
        // backgroundColor: Colors.amber,
        leading: Container(
          margin: EdgeInsets.only(left: 20),
          child: Image.asset('assets/images/studieicon.png'),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 26, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Log in',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  const Text(
                    'Use the email you registered with.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Roboto',
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 30),
              child: Column(
                children: [
                  Reusableform(label: 'Email'),
                  SizedBox(height: 20),
                  Reusableform(label: 'Password'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
