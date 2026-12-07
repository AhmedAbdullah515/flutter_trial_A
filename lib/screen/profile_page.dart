import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
// import 'package:flutter_application_trial_a/provider/profile_profider.dart';
import 'package:flutter_triala/provider/profile_profider.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  TextEditingController name=TextEditingController();
    TextEditingController email=TextEditingController();
      TextEditingController phone=TextEditingController();
        
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        title: Text("profile Page",style: TextStyle(color: Colors.white,fontWeight: .bold),),
        leading: IconButton(onPressed: (){
          context.read<ProfileProfider>().user=null;
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
      ),
      body:  Consumer<ProfileProfider>(builder: (context, value, child) {
        final data=value.user;
        if(data==null){
          value.getuserpro();
          return Center(child: CircularProgressIndicator());
        }
        return Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.account_circle,size: 160,),
            SizedBox(height: 20,),
             TextFormField(
              controller: name,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(borderRadius: .circular(20))
                ),
              ),
                SizedBox(height: 6,),
                TextFormField(
              controller: email,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(borderRadius: .circular(20))
                ),
              ),
                SizedBox(height: 6,),
                TextFormField(
           controller: phone,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(borderRadius: .circular(20))
                ),
              ),
              ElevatedButton(onPressed: (){
                context.read<ProfileProfider>().updateuserpr(name: name.text, email: email.text, phone: phone.text);
              }, child: Text("Update",style: TextStyle(color: Colors.white),),style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),)
          ],
        );

      },) ,
    );
  }
}