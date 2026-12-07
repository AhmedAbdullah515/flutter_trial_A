import 'package:dio/dio.dart';
import 'package:flutter_triala/model/notes_model.dart';
// import 'package:flutter_application_trial_a/model/auth_model.dart';
// import 'package:flutter_application_trial_a/model/notes_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotesService {
  static Dio dio = Dio();
  static Future<NotesModel> getnotes() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      print(token);
      Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Notes",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return NotesModel.fromJson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> addnotes({
    required String title,
    required String des,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Notes",
        options: Options(headers: {"Authorization": "Bearer $token"}),
        data: {"title": title, "description": des},
      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> deletenotes({required int id}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.delete(
        "https://notesapiapp.runasp.net/api/Notes/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }
}
