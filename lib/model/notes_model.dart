class NotesModel {
 final List<Note>notes;

  NotesModel({required this.notes});
  factory NotesModel.fromJson(Map json){
    final templist=json["notes"].map<Note>(
      (item){
        return Note(id: item["id"],title: item["title"], des: item["description"], date: item["date"]);
      }
    ).toList();
    return NotesModel(notes: templist);
  }
}
class Note{
  final int id;
  final String title;
  final String des;
  final String date;

  Note({required this.id,required this.title, required this.des, required this.date});
}