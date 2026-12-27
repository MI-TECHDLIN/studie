import 'package:flutter/material.dart';

enum process_state { ready, processing, failed }

class Reusbale_libcard extends StatelessWidget {
  Reusbale_libcard({required this.state});

  String state;

  Color txtcolor(String state) {
    '''
conversion for text color thorugh the context state
''';
    switch (state) {
      case 'Ready':
        return Color(0xff2E7D32);
      case 'Processing':
        return Color(0xff3457D5);
      case 'Failed':
        return Color(0xffC62828);
    }

    return Color(0xFFE3E31B);
  }

  Color bgtxtcolor(String state) {
    '''
conversion for backgound text color throught the context states
''';
    switch (state) {
      case 'Ready':
        return Color(0x192E7D32);
      case 'Processing':
        return Color(0x193457D5);

      case 'Failed':
        return Color(0x19C62828);
    }
    return Color(0x18E3E31B);
  }

  double widthpixelconverter(String state) {
    switch (state) {
      case 'Ready':
        return 70;

      case 'Processing':
        return 90;

      case 'Failed':
        return 57;
      default:
        70;
    }
    return 70;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text('42 pages'),
            ],
          ),

          Container(
            margin: EdgeInsets.only(top: 18),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bgtxtcolor(state),
              borderRadius: BorderRadius.circular(9999),
            ),
            height: 26,
            width: widthpixelconverter(state),
            child: Text(
              state,
              style: TextStyle(
                color: txtcolor(state),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
