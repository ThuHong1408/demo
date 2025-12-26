import 'package:flutter/material.dart';



class Myplace extends StatelessWidget {

  const Myplace({super.key});



  @override

  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(
        child: myBody(),
      ),

    );

  }

  Widget myBody(){

    return ListView(
      scrollDirection: Axis.vertical,
      children: List.generate(20, (index) => item())

    );

  }

  Widget item(){

    //return Text("Lop 1");

    return Container(

      height: 120,

      padding: EdgeInsets.all(10),

      margin: EdgeInsets.only(top: 0, left: 10, right: 10, bottom: 10),

      decoration: BoxDecoration(

        border: Border.all(color: Colors.black),

        color: Colors.amberAccent,

        borderRadius: BorderRadius.circular(10)

      ),

      child: Row(

        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Column(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text("XML và ứng dụng - Nhóm 1", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),

                  Text("2025-2026.1.TIN4583.001")

                ],

              ),

              Text("50 students")

            ],
          ),



          IconButton(onPressed: (){

            print("Hello");

          }, icon: Icon(Icons.more_horiz))

        ],

        ),

    );

  }

}