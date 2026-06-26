import 'package:flutter/material.dart';

class Myapp extends StatelessWidget {
  int day = 91;
  String name = "himanshu tyagi";

  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: 
        AppBar(
          title: Text("Catelog App"),
          centerTitle: true,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white ,
        ),
        body: Center(child: Container(child: Text("welcome $name to flutter"))),
        drawer: Drawer(),
      ),
    );
  }
}
