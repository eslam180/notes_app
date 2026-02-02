import 'package:flutter/material.dart';
import 'package:notesapp/constants.dart';

class CustomSearchIcon extends StatelessWidget {
  const CustomSearchIcon({super.key, required this.icon, this.ontap});
  final IconData icon;
  final void Function()? ontap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:ontap,
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            color: Color(0xff3B3B3B),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 28, color: kColor),
        ),
      ),
    );
  }
}
