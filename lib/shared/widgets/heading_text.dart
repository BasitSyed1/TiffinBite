import 'package:flutter/material.dart';

class HeadingText extends StatelessWidget {
  final String text;
  final double size;

  const HeadingText(this.size, {super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }
}
