import 'package:flutter/material.dart';

class Splashscreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/studieicon.png'),
              SizedBox(
                child: const Text(
                  'Studie',
                  style: TextStyle(fontFamily: 'Ribeye', fontSize: 35),
                ),
              ),
              SizedBox(
                child: Text(
                  'Ask your notes anything',
                  style: TextStyle(fontFamily: 'Reenie_Beanie', fontSize: 25),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
