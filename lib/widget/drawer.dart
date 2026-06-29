import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Mydrawer extends StatelessWidget {
  const Mydrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final userpicurl =
        "https://uxwing.com/wp-content/themes/uxwing/download/peoples-avatars/user-profile-icon.png";
    return Drawer(
      child: Container(
        color: Colors.deepPurple,
        child: ListTileTheme(
          textColor: Colors.white,
          iconColor: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                accountName: const Text(
                  "Himanshu Tyagi",
                  style: TextStyle(color: Colors.white),
                ),
                accountEmail: const Text(
                  "himanshu@gmail.com",
                  style: TextStyle(color: Colors.white),
                ),
                currentAccountPicture:  CircleAvatar(
                  backgroundImage: NetworkImage(userpicurl),
                ),
                decoration: const BoxDecoration(color: Colors.deepPurple),
              ),
              const ListTile(
                leading: Icon(CupertinoIcons.home),
                title: Text("Home"),
              ),
              const ListTile(
                leading: Icon(CupertinoIcons.profile_circled),
                title: Text("Profile"),
              ),
              const ListTile(leading: Icon(Icons.email), title: Text("Email")),
            ],
          ),
        ),
      ),
    );
  }
}
