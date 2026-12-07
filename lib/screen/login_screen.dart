import 'package:flutter/material.dart';
import 'package:flutter_triala/provider/auth_provider.dart';
import 'package:flutter_triala/screen/home_page.dart';
import 'package:flutter_triala/screen/signup_screen.dart';
import 'package:flutter_triala/widget/custom_textformfield.dart';
// import 'package:flutter_application_trial_a/model/auth_model.dart';
// import 'package:flutter_application_trial_a/provider/auth_provider.dart';
// import 'package:flutter_application_trial_a/screen/home_page.dart';
// import 'package:flutter_application_trial_a/screen/signup_screen.dart';
// import 'package:flutter_application_trial_a/widget/custom_textformfield.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> fromKey = GlobalKey<FormState>();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providobj = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        title: Text(
          "Login Page",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),
      body: Form(
        key: fromKey,
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/Screenshot (7).png"),
            ),
            SizedBox(height: 6),
            Text(
              "Login",
              style: TextStyle(color: Colors.black, fontWeight: .bold),
              textAlign: .center,
            ),
            SizedBox(height: 20),
            CustomTextformfield(
              controller: email,
              label: "Email",
              prefixIcon: Icons.email,
            ),
            SizedBox(height: 6),
            CustomTextformfield(
              controller: password,
              label: "Password",
              prefixIcon: Icons.lock,
              suffixIcon: Icons.visibility,
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                if (fromKey.currentState!.validate()) {
                  bool success = await providobj.login(
                    email: email.text,
                    password: password.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        providobj.auth?.message ?? "please try agine",
                      ),
                      backgroundColor: success ? Colors.green : Colors.red,
                    ),
                  );
                  if (success) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }
                }
              },
              child: Text(
                "Login",
                style: TextStyle(color: Colors.white, fontWeight: .bold),
                textAlign: .center,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                shape: RoundedRectangleBorder(borderRadius: .circular(20)),
              ),
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                Text(
                  "Don't have account?",
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  },
                  child: Text(
                    "Sign Up",
                    style: TextStyle(color: Colors.red, fontWeight: .bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
