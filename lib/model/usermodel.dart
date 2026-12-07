class Usermodel {
   String name;
   String email;
   String phone;
  Usermodel({ required this.name, required this.email, required this.phone});
  factory Usermodel.fromJson(Map json){
    return Usermodel( name: json["name"], email: json["email"], phone: json["phone"]);
  }
}

