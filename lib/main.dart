import 'package:flutter/material.dart';
void main(){
  runApp(Myapp());
}


class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: 
        Center(
          child: Container(
            child: Text("welcome to flutter"),
          ),
        )
      ),
    );
  }
}