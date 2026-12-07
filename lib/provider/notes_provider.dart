import 'package:flutter/foundation.dart';
import 'package:flutter_triala/model/notes_model.dart';
import 'package:flutter_triala/service/notes_service.dart';
// import 'package:flutter_application_trial_a/model/notes_model.dart';
// import 'package:flutter_application_trial_a/service/notes_service.dart';

class NotesProvider extends ChangeNotifier{
  NotesModel? note;
  Future<void>getnotepro()async{
    note= await NotesService.getnotes();
    notifyListeners();
  }
  Future<void> addnetepro({required String title,required String des})async{
    await NotesService.addnotes(title: title, des: des);
    await getnotepro();
  }
   Future<void> deletenetepro({required int id})async{
    await NotesService.deletenotes(id: id);
    await getnotepro();
  }

}