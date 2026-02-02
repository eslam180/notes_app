part of 'addnote_cubit.dart';

abstract class AddnoteState {}

final class AddnoteInitial extends AddnoteState {}

final class AddnoteLoading extends AddnoteState {}

final class AddnoteSuccess extends AddnoteState {}

final class AddnoteFailure extends AddnoteState {
  AddnoteFailure(this.errorMessage);
  final String errorMessage;
}
