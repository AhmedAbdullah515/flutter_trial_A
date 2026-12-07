import 'package:flutter/material.dart';
import 'package:flutter_triala/provider/auth_provider.dart';
import 'package:flutter_triala/provider/notes_provider.dart';
import 'package:flutter_triala/provider/profile_profider.dart';
import 'package:flutter_triala/screen/signup_screen.dart';
// import 'package:flutter_application_trial_a/provider/auth_provider.dart';
// import 'package:flutter_application_trial_a/provider/notes_provider.dart';
// import 'package:flutter_application_trial_a/provider/profile_profider.dart';
// import 'package:flutter_application_trial_a/screen/signup_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  //fatma gomaa jfjfsfjkj
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => NotesProvider()),
        ChangeNotifierProvider(create: (context) => ProfileProfider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SignupScreen(),
      ),
    );
  }
}
