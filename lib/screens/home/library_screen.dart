import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 200,
        leading: Container(
          width: 100,
          margin: EdgeInsets.only(left: 20),
          child: Text(
            'Library',
            style: TextStyle(
              fontSize: 25,
              fontFamily: 'Roboto',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 12, horizontal: 30),

            height: 85,
            width: 343,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(width: 1.5, color: Color(0xffDADDE6)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Bilogy Week 3 notes.pdf',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('42 pages'),
                  ],
                ),

                Container(
                  margin: EdgeInsets.only(top: 18),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Color(0x192E7D32),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  height: 26,
                  width: 70,
                  child: Text(
                    'Ready',
                    style: TextStyle(
                      color: Color(0xff2E7D32),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
