import 'package:dio/dio.dart';
import 'package:flutter_triala/model/auth_model.dart';
// import 'package:flutter_application_trial_a/model/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio=Dio();
  static Future<AuthModel>login({required String email,required String password})async{
    try{
      Response response =await dio.post("https://notesapiapp.runasp.net/api/Auth/login",data: {
    "email":email,
    "password":password
      });
      if(response.data["status"]==true){
        SharedPreferences prefs= await SharedPreferences.getInstance();
        await prefs.setString("token", response.data["data"]["token"]);
          
      }
      return AuthModel.fromJson(response.data);
    }
  on DioException catch(dioerror){
    throw Exception(dioerror.message);
  }
  catch(othererror){
    throw Exception(othererror.toString());
  }
  }
   static Future<AuthModel>register({required String name,required String email,required String phone,required String password,})async{
    try{
      Response response =await dio.post("https://notesapiapp.runasp.net/api/Auth/register",data: {
        "name":name,
    "email":email,
    "phone":phone,
    "password":password
      });
      return  AuthModel.fromJson(response.data);
  
    }
  on DioException catch(dioerror){
    throw Exception(dioerror.message);
  }
  catch(othererror){
    throw Exception(othererror.toString());
  }
  }
}