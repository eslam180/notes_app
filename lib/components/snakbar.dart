import 'package:flutter/material.dart';
import 'package:notesapp/constants.dart';

void snackBar(BuildContext context, String message, ) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: Duration(milliseconds: 4000),
      backgroundColor: kColor,
   
     
      content: Text(
        message,
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    ),
  );
}
