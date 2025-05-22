import 'package:flutter/material.dart';

class Headingtext extends StatelessWidget {
  String text;
  double size;
   Headingtext(this.size,{super.key, required this.text,});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: TextStyle(fontSize: size, fontWeight: FontWeight.w600, color: Colors.black),);
  }
}
