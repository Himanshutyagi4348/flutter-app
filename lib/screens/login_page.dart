import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newapp/utils/routes.dart';

class loginPage extends StatefulWidget {
  const loginPage({super.key});

  @override
  State<loginPage> createState() => _loginPageState();
}

class _loginPageState extends State<loginPage> {
  String name = "";
  final _formkey = GlobalKey<FormState>();
  movetohome(BuildContext context) {}
  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color.fromARGB(255, 255, 255, 255),
      child: Column(
        children: [
          Image.asset("image/login.png", fit: BoxFit.cover),
          SizedBox(height: 40),
          Text(
            "Welcome $name",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,

              fontSize: 20,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  SizedBox(height: 40),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Enter Username",
                      labelText: "username",
                    ),
                    onChanged: (value) {
                      setState(() {
                        name = value;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "please enter the username";
                      } else if (value.length < 6) {
                        return "password length should be 6";
                      }

                      return null;
                    },
                  ),
                  SizedBox(height: 40),
                  TextFormField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Enter Password",
                      labelText: "password",
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "password length should be 6";
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                           if (_formkey.currentState!.validate()) {
                            Navigator.pushNamed(context, Myroutes.homeroute);
                          }
                        },
                        child: Text("Login"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            127,
                            38,
                            252,
                          ),
                          foregroundColor: Colors.white,
                        ),
                      ),
                      SizedBox(width: 20),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text("Register"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            127,
                            38,
                            252,
                          ),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
