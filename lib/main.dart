import 'package:flutter/material.dart';
import 'package:newapp/screens/home_page.dart';
import 'package:newapp/screens/login_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/utils/routes.dart';

void main() {
  runApp(
    MaterialApp(
      themeMode: ThemeMode.light,

      theme: ThemeData(
        primaryColor:  Colors.white,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.white,
       
      ),
      debugShowCheckedModeBanner: false,

      initialRoute: Myroutes.homeroute,
      routes: {
        "/":(context) => loginPage(),
        Myroutes.homeroute: (context) => Myapp()
      , Myroutes.loginroute: (context) => loginPage()},
    ),
  );
}
