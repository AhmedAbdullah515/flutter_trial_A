class AuthModel {
  final String message;
  final bool status;
  // final Map User;
  final Map? data;

  AuthModel({required this.message, required this.status, required this.data});
  factory AuthModel.fromJson(Map json) {
    return AuthModel(
      message: json["message"],
      status: json["status"],
      data: json["data"] ?? {},
      // User: json["user"]
    );
  }
}
// class UserModel {

//    String name;
//    String email;
//    String phone;

//   UserModel({ required this.name, required this.email, required this.phone});
//   factory UserModel.fromJson(Map json){
//     return UserModel( name: json["name"], email: json["email"], phone: json["phone"]);
//   }

