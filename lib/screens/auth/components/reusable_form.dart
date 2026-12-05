import 'package:flutter/material.dart';

class Reusableform extends StatelessWidget {
  Reusableform({required this.label});

  String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w500)),

          Container(
            margin: EdgeInsets.only(top: 10),
            decoration: BoxDecoration(
              color: Color(0xACF5F6F9),
              border: Border.all(color: Color(0xffDADDE6)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
