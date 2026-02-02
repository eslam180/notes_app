import 'package:flutter/material.dart';
import 'package:notesapp/Pages/modal_bottom_sheet_page.dart';
import 'package:notesapp/constants.dart';

class FloatingActionButtom extends StatelessWidget {
  const FloatingActionButtom({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          
          isScrollControlled: true,
          context: context,
          builder: (context) {
            return const ShowModalBottomSheet();
          },
        );
      },
      child: Container(
        height: 55,
        width: 55,
        decoration: BoxDecoration(
          color: kColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.add, size: 30, color: Colors.white),
      ),
    );
  }
}
