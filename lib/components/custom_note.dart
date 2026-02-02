import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/Pages/edit_note_page.dart';
import 'package:notesapp/components/snakbar.dart';
import 'package:notesapp/cubits/showNote/show_note_cubit.dart';
import 'package:notesapp/models/note_model.dart';

class CustomNote extends StatelessWidget {
  const CustomNote({
    super.key,
    required this.note,
  });
 final NoteModel note;
  @override

  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return EditNote(note: note);
              },
            ),
          );
        },
        child: Container(
          height: 180,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Color(note.noteColor),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10, left: 10, top: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ListTile(
                  title: Text(note.title, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 25,)),
                  trailing: GestureDetector(
                    onTap: () {
                      note.delete();
                      
                      BlocProvider.of<ShowNoteCubit>(context).showNotes();
                      snackBar(context, 'Note Deleted');
                    },
                    child: Icon(Icons.delete, size: 33),
                  ),
                  subtitle: Text(
                    note.content,
                    softWrap: true,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                     
                    ),
                  ),
                ),
        
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 20, bottom: 0),
                      child: Text(note.date),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
