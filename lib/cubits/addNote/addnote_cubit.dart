import 'package:bloc/bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:notesapp/constants.dart';
import 'package:notesapp/models/note_model.dart';

part 'addnote_state.dart';

class AddnoteCubit extends Cubit<AddnoteState> {
  AddnoteCubit() : super((AddnoteInitial()));

  Future<void> addNotes(NoteModel note) async {
    emit(AddnoteLoading());
    try {
      var notesBox = Hive.box<NoteModel>(kNoteBox);
      await notesBox.add(note);
      emit(AddnoteSuccess());
    } catch (e) {
      emit(AddnoteFailure(e.toString()));
    }
  }
}
