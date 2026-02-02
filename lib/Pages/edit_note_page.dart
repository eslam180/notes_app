import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/components/custom_color_item.dart';
import 'package:notesapp/components/custom_search_icon.dart';
import 'package:notesapp/components/custom_text_field.dart';
import 'package:notesapp/components/custom_title_text.dart';
import 'package:notesapp/components/snakbar.dart';
import 'package:notesapp/cubits/showNote/show_note_cubit.dart';
import 'package:notesapp/models/note_model.dart';

class EditNote extends StatefulWidget {
  const EditNote({super.key, required this.note});
  final NoteModel note;

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  String? title, content;
  int? color;
  late TextEditingController titleController;
  late TextEditingController contentController;
  Color selectedColor = const Color(0xFF000000);
  @override
  void initState() {
    titleController = TextEditingController(text: widget.note.title);
    contentController = TextEditingController(text: widget.note.content);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff2F2F2F),

      appBar: AppBar(
        backgroundColor: Color(0xff2F2F2F),
        title: CustomTitleText(title: 'Edit Note'),
        actions: [
          CustomSearchIcon(
            icon: Icons.check,
            ontap: () {
              widget.note.title = title ?? widget.note.title;
              widget.note.content = content ?? widget.note.content;
              widget.note.noteColor = color ?? widget.note.noteColor;
              widget.note.save();
              BlocProvider.of<ShowNoteCubit>(context).showNotes();
              snackBar(context, 'Note updated');
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 70, right: 16, left: 16),
        child: Column(
          children: [
            CustomTextField(
              controller: titleController,
              hintText: 'title',
              onchanged: (value) {
                title = value;
              },
            ),
            SizedBox(height: 20),
            CustomTextField(
              controller: contentController,
              hintText: 'content',
              maxLines: 5,
              onchanged: (value) {
                content = value;
              },                                            
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ColorItem(
                  isSelected: selectedColor == const Color(0xFFE0CFCE),

                  backgroundColor: Color(0xFFE0CFCE),
                  ontap: () {
                    setState(() {
                      selectedColor = const Color(0xFFE0CFCE);
                    });
                    color = Color(0xFFE0CFCE).toARGB32();
                  },
                ),
                SizedBox(width: 10),
                ColorItem(
                  isSelected: selectedColor == const Color(0xFF4BBDF6),
                  backgroundColor: Color(0xFF4BBDF6),
                  ontap: () {
                    setState(() {
                      selectedColor = const Color(0xFF4BBDF6);
                    });
                    color = Color(0xFF4BBDF6).toARGB32();
                  },
                ),
                SizedBox(width: 10),
                ColorItem(
                  isSelected: selectedColor == Color(0xffD9E76C),
                  backgroundColor: Color(0xffD9E76C),
                  ontap: () {
                    setState(() {
                      selectedColor = Color(0xffD9E76C);
                    });
                    color = Color(0xffD9E76C).toARGB32();
                  },
                ),
                SizedBox(width: 10),
                ColorItem(
                  isSelected: selectedColor == Color(0xFF76A4B7),
                  backgroundColor: Color(0xFF76A4B7),
                  ontap: () {
                    setState(() {
                      selectedColor = Color(0xFF76A4B7);
                    });
                    color = Color(0xFF76A4B7).toARGB32();
                  },
                ),
                SizedBox(width: 10),
                ColorItem(
                  isSelected: selectedColor == Color(0xFFB68BA3),
                  backgroundColor: Color(0xFFB68BA3),
                  ontap: () {
                    setState(() {
                      selectedColor = Color(0xFFB68BA3);
                    });
                    color = Color(0xFFB68BA3).toARGB32();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
