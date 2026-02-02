part of 'show_note_cubit.dart';

sealed class ShowNoteState {}

final class ShowNoteInitial extends ShowNoteState {}

final class ShowNoteSuccess extends ShowNoteState {}

final class ShowNoteLoading extends ShowNoteState {}

final class ShowNoteFailure extends ShowNoteState {}
