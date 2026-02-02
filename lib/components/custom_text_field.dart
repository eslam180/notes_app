import 'package:flutter/material.dart';
import 'package:notesapp/constants.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    this.maxLines = 1,
    this.onsaved, this.onchanged, this.controller,
  });
  final int maxLines;
  final String hintText;
  final void Function(String?)? onsaved;
  final void Function(String)? onchanged;
  final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(color: Colors.white),
      onSaved: onsaved,
      onChanged: onchanged,
controller: controller,
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return 'Field is required';
        } else {
          return null;
        }
      },
      maxLines: maxLines,

      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: kColor, fontSize: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: BorderSide(color: kColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: BorderSide(color: Colors.white),
        ),
        errorBorder: OutlineInputBorder( borderRadius: BorderRadius.circular(7),
          borderSide: BorderSide(color: Colors.redAccent.shade100),),
          focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(7),
          borderSide: BorderSide(color: Colors.redAccent.shade100),)
          
      ),
    );
  }
}
