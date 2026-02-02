import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/components/custom_title_text.dart';
import 'package:notesapp/components/floating_action_buttom.dart';
import 'package:notesapp/components/custom_note.dart';
import 'package:notesapp/cubits/showNote/show_note_cubit.dart';
import 'package:notesapp/models/note_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  initState() {
    super.initState();
    BlocProvider.of<ShowNoteCubit>(context).showNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff2F2F2F),
      appBar: AppBar(
        backgroundColor: Color(0xff2F2F2F),
        title: CustomTitleText(title: 'Notes'),
      ),
      floatingActionButton: FloatingActionButtom(),

      body: Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        child: BlocBuilder<ShowNoteCubit, ShowNoteState>(
          builder: (context, state) {
            List<NoteModel> notes = BlocProvider.of<ShowNoteCubit>(
              context,
            ).notes!;
            return ListView.builder(
              physics: BouncingScrollPhysics(),
              itemCount: notes.length,
              itemBuilder: (BuildContext context, int index) {
                return CustomNote(note: notes[index]);
              },
            );
          },
        ),
      ),
    );
  }
}
