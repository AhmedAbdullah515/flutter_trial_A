import 'package:flutter/material.dart';
import 'package:flutter_triala/provider/notes_provider.dart';
import 'package:flutter_triala/screen/add_note.dart';
import 'package:flutter_triala/screen/profile_page.dart';
import 'package:flutter_triala/widget/neote_item.dart';
// import 'package:flutter_application_trial_a/provider/notes_provider.dart';
// import 'package:flutter_application_trial_a/screen/add_note.dart';
// import 'package:flutter_application_trial_a/screen/profile_page.dart';
// import 'package:flutter_application_trial_a/widget/neote_item.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final providerobj = context.read<NotesProvider>();
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 232, 134, 167),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            crossAxisAlignment: .start,
            children: [
              Icon(Icons.playlist_add_check, color: Colors.white, size: 40),
              SizedBox(width: 2),
              Text(
                "Notes",
                style: TextStyle(color: Colors.white, fontWeight: .bold),
              ),
              SizedBox(width: 9),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage()),
                  );
                },
                icon: Icon(Icons.person, color: Colors.black),
              ),
            ],
          ),
          Expanded(
            child: Container(
              height: 300,
              width: 500,
              child: Consumer<NotesProvider>(
                builder: (context, value, child) {
                  final data = value.note?.notes;
                  if (data == null) {
                    value.getnotepro();
                    return Center(child: CircularProgressIndicator());
                  } else {
                    return (ListView.builder(
                      itemCount: value.note!.notes.length,
                      itemBuilder: (context, index) {
                        return NeoteItem(
                          item: data[index],
                          onDelete: () {
                            providerobj.deletenetepro(id: data[index].id);
                          },
                        );
                      },
                    ));
                  }
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return AddNote();
            },
          );
        },
        child: Icon(Icons.add, color: Colors.black),
        shape: RoundedRectangleBorder(borderRadius: .circular(30)),
      ),
    );
  }
}
