import 'package:flutter/material.dart';

class Myplace extends StatelessWidget {
  const Myplace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          block1(),
          block2(),
          block3(),
          block4(),
        ],
      ),
    );
  }

  Widget block1() {
    var src =
        "https://images.unsplash.com/photo-1758776426509-ce8772f42bbe?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwxNnx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(src);
  }

  Widget block2() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Oeschinen Lake Campground",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                "Kandersteg, Switzerland",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.red),
              SizedBox(width: 4),
              Text("41"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: const [
              Icon(Icons.call, color: Colors.blue),
              SizedBox(height: 4),
              Text("CALL"),
            ],
          ),
          Column(
            children: const [
              Icon(Icons.near_me, color: Colors.blue),
              SizedBox(height: 4),
              Text("ROUTE"),
            ],
          ),
          Column(
            children: const [
              Icon(Icons.share, color: Colors.blue),
              SizedBox(height: 4),
              Text("SHARE"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block4() {
    var data = "Chao moi nguoi, một ngày tốt lành";
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Text(data),
    );
  }
}
