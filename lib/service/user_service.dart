import 'package:dio/dio.dart';
import 'package:flutter_triala/model/usermodel.dart';
// import 'package:flutter_application_trial_a/model/auth_model.dart';
// import 'package:flutter_application_trial_a/model/usermodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  static Dio dio = Dio();
  static Future<Usermodel> userdata() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Profile",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return Usermodel.fromJson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> updateprofile({
    required String name,
    required String email,
    required String phone,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.put(
        "https://notesapiapp.runsasp.net/api/Profile",
        data: {"name": name, "email": email, "phone": phone},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }
}
