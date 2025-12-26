import 'package:flutter/material.dart';
import 'package:flutter_project_1/main_My_Home_Page.dart';

void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp ({super.key});

  @override 
  Widget build(BuildContext context){
    return MaterialApp(
      home:MyHomePage(),
    );
  }
}