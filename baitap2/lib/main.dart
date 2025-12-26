import 'package:flutter/material.dart';

//import 'package:firebase_core/firebase_core.dart';

//import 'screens/home_screen.dart';

//import 'my_place.dart';

import 'myplace.dart';



void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  //await Firebase.initializeApp();

  runApp(const MyApp());

}



class MyApp extends StatelessWidget {

  const MyApp({super.key});



  @override

  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      //title: 'Quản lý chi tiêu',

      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

      ),

      //home: const MyPlace(),

      home: const Myplace(),

    );

  }

}