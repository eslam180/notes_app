import 'package:flutter/material.dart';
import 'package:notesapp/components/add_note_form.dart';
import 'package:notesapp/components/snakbar.dart';
import 'package:notesapp/constants.dart';
import 'package:notesapp/cubits/addNote/addnote_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:notesapp/cubits/showNote/show_note_cubit.dart';

class ShowModalBottomSheet extends StatelessWidget {
  const ShowModalBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddnoteCubit(),
      child: SingleChildScrollView(
        child: Container(
        //  height: MediaQuery.of(context).size.height * 0.56,
          decoration: BoxDecoration(
            color: Color(0xff2F2F2F),
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(16),
              topLeft: Radius.circular(16),
            ),
          ),

          child: BlocConsumer<AddnoteCubit, AddnoteState>(
            listener: (context, state) {
              if (state is AddnoteSuccess) {
                BlocProvider.of<ShowNoteCubit>(context).showNotes();
                Navigator.pop(context);
                snackBar(context, 'Note Added');
              } else if (state is AddnoteFailure) {
                debugPrint('failed ,${state.errorMessage}');
              }
            },
            builder: (context, state) {
              return Center(
                child: ModalProgressHUD(
                  opacity: 0.001,
                  blur: 0.01,
                  color: kColor,
                  inAsyncCall: state is AddnoteLoading ? true : false,
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: 50,
                      right: 16,
                      left: 16,
                      bottom: MediaQuery.of(context).viewInsets.bottom,
                    ),
                    child: AddNoteForm(),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
