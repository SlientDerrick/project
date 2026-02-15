import 'package:flutter/material.dart';
import 'data.dart';
import 'update.dart';
import 'about.dart';
import 'login.dart';

class ProfilePage extends StatefulWidget{
  final UserData userData;
  const ProfilePage({super.key, required this.userData});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>{
  @override
  Widget build(BuildContext context)
  {
    return ListView(
      children: [
        //Update Profile
        ListTile(
          leading: const Icon(Icons.manage_accounts),
          title: const Text("Update Profile"),
          onTap: (){
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (context) => UpdatePage(userData: widget.userData,))
            );
          }
        ),

        //About Us
        ListTile(
          leading: const Icon(Icons.business_outlined),
          title: const Text("About Us"),
          onTap: (){
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (context) => const AboutPage())
            );
          }
        ),

        //Logout
        ListTile(
          leading: const Icon(Icons.logout),
          title: const Text("Logout"),
          onTap: (){
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (context) => const LoginPage())
            );
          }
        )
      ],
    );
  }
}