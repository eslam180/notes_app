import 'package:flutter/material.dart';

class ColorItem extends StatelessWidget {
  const ColorItem({
    super.key,
    required this.backgroundColor,
    this.ontap,  this.isSelected=false,

  });
  final Color backgroundColor;
  final void Function()? ontap;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return isSelected
        ? GestureDetector(
            onTap: ontap,
            child: CircleAvatar(
              backgroundColor: backgroundColor,
              radius: 27.5,
              child: Icon(Icons.check, color: Colors.black),
            ),
          )
        : GestureDetector(
            onTap: ontap,
            child: CircleAvatar(backgroundColor: backgroundColor, radius: 25),
          );
  }
}
