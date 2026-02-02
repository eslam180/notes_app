import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' ;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:notesapp/Pages/home_page.dart';
import 'package:notesapp/constants.dart';
import 'package:notesapp/cubits/showNote/show_note_cubit.dart';

import 'package:notesapp/models/note_model.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(kNoteBox);
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ShowNoteCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'Cause',
          appBarTheme: const AppBarTheme(foregroundColor: kColor),
        ),
        home: HomePage(),
      ),
    );
  }
}
