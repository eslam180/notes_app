import 'package:flutter/material.dart';
import 'package:notesapp/constants.dart';

class CustomButtom extends StatelessWidget {
  const CustomButtom({super.key, required this.onPressed});

  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 55,

      child: ElevatedButton(
        onPressed: onPressed,

        style: ElevatedButton.styleFrom(
          backgroundColor:  kColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        ),

        child: Text('Add', style: TextStyle(fontSize: 18, color: Colors.black)),
      ),
    );
  }
}
