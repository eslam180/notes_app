import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/components/custom_buttom.dart';
import 'package:notesapp/components/custom_color_item.dart';
import 'package:notesapp/components/custom_text_field.dart';
import 'package:notesapp/cubits/addNote/addnote_cubit.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:intl/intl.dart';

class AddNoteForm extends StatefulWidget {
  const AddNoteForm({super.key});

  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}

class _AddNoteFormState extends State<AddNoteForm> {
  final GlobalKey<FormState> formkey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  String? title, content;
  Color? color;

  Color selectedColor = const Color(0xFF000000);
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formkey,
      autovalidateMode: autovalidateMode,
      child: Column(
        children: [
          CustomTextField(
            hintText: 'Title',
            onsaved: (value) {
              title = value;
            },
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Content',
            maxLines: 5,
            onsaved: (value) {
              content = value;
            },
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ColorItem(
                backgroundColor: Color(0xFFE0CFCE),
                ontap: () {
                  setState(() {
                    selectedColor = const Color(0xFFE0CFCE);
                    color = Color(0xFFE0CFCE);
                  });
                },
                isSelected: selectedColor == const Color(0xFFE0CFCE),
              ),
              SizedBox(width: 10),
              ColorItem(
                backgroundColor: Color(0xFF4BBDF6),
                ontap: () {
                  setState(() {
                    selectedColor = const Color(0xFF4BBDF6);
                    color = Color(0xFF4BBDF6);
                  });
                },
                isSelected: selectedColor == const Color(0xFF4BBDF6),
              ),
              SizedBox(width: 10),
              ColorItem(
                backgroundColor: Color(0xffD9E76C),
                ontap: () {
                  setState(() {
                    selectedColor = Color(0xffD9E76C);
                    color = Color(0xffD9E76C);
                  });
                },
                isSelected: selectedColor == Color(0xffD9E76C),
              ),
              SizedBox(width: 10),
              ColorItem(
                backgroundColor: Color(0xFF76A4B7),
                ontap: () {
                  setState(() {
                    selectedColor = Color(0xFF76A4B7);
                    color = Color(0xFF76A4B7);
                  });
                },
                isSelected: selectedColor == Color(0xFF76A4B7),
              ),
              SizedBox(width: 10),
              ColorItem(
                backgroundColor: Color(0xFFB68BA3),
                ontap: () {
                  setState(() {
                    selectedColor = Color(0xFFB68BA3);
                    color = Color(0xFFB68BA3);
                  });
                },
                isSelected: selectedColor == Color(0xFFB68BA3),
              ),
            ],
          ),
          const SizedBox(height: 20),
          CustomButtom(
            onPressed: () {
              if (formkey.currentState!.validate()) {
                formkey.currentState!.save();

                var note = NoteModel(
                  title: title!,
                  content: content!,
                  date: DateFormat('MMM d, yyyy').format(DateTime.now()),
                  noteColor: color == null
                      ? Color(0xffE5D352).toARGB32()
                      : color!.toARGB32(),
                );
                BlocProvider.of<AddnoteCubit>(context).addNotes(note);
              } else {
                autovalidateMode = AutovalidateMode.always;
                setState(() {});
              }
            },
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
