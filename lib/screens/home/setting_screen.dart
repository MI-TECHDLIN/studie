import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 200,
        leading: Container(
          margin: EdgeInsets.only(left: 20),
          child: Text(
            'Settings',
            style: TextStyle(
              fontSize: 25,
              fontFamily: 'Roboto',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [Container(child: Column(children: [
      
    ],
  ))],
        ),
      ),
    );
  }
}
