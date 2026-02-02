import 'package:flutter/material.dart';
import 'package:notesapp/constants.dart';

class CustomTitleText extends StatelessWidget {
  const CustomTitleText({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: kColor,
        fontSize: 27,
      ),
    );
  }
}
