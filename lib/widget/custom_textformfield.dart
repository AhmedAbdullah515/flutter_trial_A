import 'package:flutter/material.dart';

class CustomTextformfield extends StatelessWidget {
  TextEditingController controller= TextEditingController();
  final String label;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final bool obscure;

  CustomTextformfield({super.key,required this.controller ,required this.label, required this.prefixIcon, this.suffixIcon,  this.obscure=false});
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        height: 50,
        child: TextFormField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(prefixIcon),
            suffixIcon: Icon(suffixIcon),
            border: OutlineInputBorder(borderRadius: .circular(30))
          ),
          validator: (value) {
            if(value==null||value.isEmpty){
              return "please fill data";
            }
            if(label=="Name"&&value.length<3){
              return "Name must be at least 3 char";
            }
             if(label=="Email"&&!value.contains("@gmail.com")){
              return "Name must be at lea";
            }
               if(label=="Password"&&value.length<8){
              return "Password must be at least 8 char";
            }
          },
        ),
      ),
    );
  }
}