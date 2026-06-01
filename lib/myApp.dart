import 'package:flutter/material.dart';
import 'package:ostad_assignment_mod_12/assignment_mod_12.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
//debugShowCheckedModeBanner: false,

      title: 'Flutter 16',
      home: Assignment_Mod_12(),
      //theme: ThemeData.dark(),

    );
  }
}