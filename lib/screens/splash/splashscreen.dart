import 'dart:async';

import 'package:flutter/material.dart';
import 'package:simple_circular_progress_bar/simple_circular_progress_bar.dart';
import 'package:studie/screens/auth/login_screen.dart';

class Splashscreen extends StatefulWidget {
  new({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  ValueNotifier<double> duration = ValueNotifier(3);
  Timer? timer;
  void countDown() {
    timer?.cancel();

    timer = Timer.periodic(Duration(seconds: 1), (time) {
      if (!mounted) {
        timer?.cancel();
        return;
      }

      if (duration.value > 0) {
        duration.value--;
        ;
      }
      if (duration.value <= 0) {
        time.cancel();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
        return;
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    countDown();
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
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

            Container(
              margin: EdgeInsets.only(top: 100),
              child: Column(
                children: [
                  SimpleCircularProgressBar(
                    size: 40,
                    maxValue: 20,
                    valueNotifier: duration,
                    backStrokeWidth: 6,
                    progressStrokeWidth: 6,
                    backColor: Color(0x235B6172),
                    progressColors: [Color(0xff3457D5)],
                    animationDuration: 1,
                  ),

                  Container(
                    margin: EdgeInsets.only(top: 20),
                    child: Text(
                      'CHECKING YOUR SESSION...',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
