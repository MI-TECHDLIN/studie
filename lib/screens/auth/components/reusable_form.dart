import 'package:flutter/material.dart';

class Reusableform extends StatelessWidget {
  const Reusableform({
    required this.label,
    this.Keyboardtype = TextInputType.text,
    required this.controller,
    this.hiddentext = false,
    required this.validator,
  });

  final String label;
  final TextEditingController controller;
  final bool hiddentext;
  final TextInputType Keyboardtype;
  final String? Function(String?) validator;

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
            child: TextFormField(
              controller: controller,
              validator: validator,
              obscureText: hiddentext,
              keyboardType: Keyboardtype,
              decoration: InputDecoration(
                hintText: 'Enter $label',
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
