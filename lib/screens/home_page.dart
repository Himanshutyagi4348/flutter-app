import 'package:flutter/material.dart';
import 'package:newapp/widget/drawer.dart';

class Myapp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        title: Text("Catelog App"),
        centerTitle: true,

        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(child: Container(child: Text("welcome to flutter"))),
      drawer: Mydrawer(),
    );
  }
}
