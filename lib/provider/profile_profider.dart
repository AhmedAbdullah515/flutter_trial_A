// import 'package:flutter/material.dart';
// import 'package:flutter_application_trial_a/model/auth_model.dart';
// import 'package:flutter_application_trial_a/model/usermodel.dart';
// import 'package:flutter_application_trial_a/service/user_service.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// // class User{

// //   String name;
// //   String email;
// //   String phone;

// //   User({required this.name, required this.email, required this.phone});

// class ProfileProfider extends ChangeNotifier{
//      Usermodel?user;
//       Future<void>getuser()async{
//         SharedPreferences prefs=await SharedPreferences.getInstance();
//         String name= await prefs.getString("name") ?? "";
//       String email= await prefs.getString("email") ?? "";
//      String phone= await prefs.getString("phone") ?? "";
//       //  user= UserModel(name: name, email:email , phone: phone);
//       user=Usermodel( name: name, email: email, phone: phone);
//       } 
//       Future<void>updateuser({required String name,required String email,required String phone})async{
//            await UserService.
//       }
// }
   import 'package:flutter/material.dart';
import 'package:flutter_triala/model/usermodel.dart';
import 'package:flutter_triala/service/user_service.dart';
// import 'package:flutter_application_trial_a/model/usermodel.dart';
// import 'package:flutter_application_trial_a/service/user_service.dart';

class ProfileProfider extends ChangeNotifier{
  Usermodel? user;
   Future<void>getuserpro()async{
     user=await  UserService.userdata();
    notifyListeners();
  }
    Future<void>updateuserpr({required String name,required String email,required String phone})async{
    await  UserService.updateprofile(name: name,email: email,phone: phone);
    getuserpro();
  }

}