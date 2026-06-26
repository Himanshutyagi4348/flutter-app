import 'package:flutter/material.dart';
import 'package:newapp/screens/home_page.dart';
import 'package:newapp/screens/login_page.dart';

void main() {
  runApp(MaterialApp(
    // home: Myapp(),
     themeMode: ThemeMode.dark,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      darkTheme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.red
      ),
      initialRoute: "/",
     routes: {
      "/": (context) => Myapp(),
      "/login":(context) => loginPage()
      },
  ));
}
