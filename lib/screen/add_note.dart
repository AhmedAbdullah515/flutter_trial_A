import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
// import 'package:flutter_application_trial_a/provider/notes_provider.dart';
import 'package:flutter_triala/provider/notes_provider.dart';
import 'package:provider/provider.dart';

class AddNote extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    String newtitle="";
     String dec="";
     final providerobj=context.read<NotesProvider>();
    return Container(
      width: double.infinity,
    decoration: BoxDecoration(
     color: Colors.white,
    
    ),
    child: Column(
      crossAxisAlignment: .center,
      mainAxisAlignment: .center,
      children: [
        Text("Add Notes",style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize: 22)),
        SizedBox(height: 20,),
        TextField(
          textAlign: .center,
          onChanged: (value) {
            newtitle=value;
          
          },
          decoration:InputDecoration(
            border: OutlineInputBorder(borderRadius: .circular(30)),
             hintText: "Title"
          ),
        ),
         SizedBox(height: 10,),
            TextField(
          textAlign: .center,
          onChanged: (value) {
            dec=value;
          
          },
          decoration:InputDecoration(
            border: OutlineInputBorder(borderRadius: .circular(30)),
             hintText: "Descreption"
          ),
        ),
        SizedBox(height: 10,),
        ElevatedButton(onPressed: (){
           providerobj.addnetepro(title: newtitle, des: dec);
        }, child: Text("Add",style: TextStyle(color: Colors.white,fontWeight: .bold),),style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent,shape: RoundedRectangleBorder(borderRadius: .circular(20))),)
      ],
    ),
    );
  }
}