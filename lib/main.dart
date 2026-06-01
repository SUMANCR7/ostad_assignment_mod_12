import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ostad_assignment_mod_12/assignment_mod_12.dart';
import 'package:ostad_assignment_mod_12/myApp.dart';

main(){
  runApp(MyApp());

}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: const Assignment_Mod_12(),
    );
  }
}