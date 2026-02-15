import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
//import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class AboutPage extends StatefulWidget{
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage>{
  //Send Email
  void _launchEmail() async{
    final Uri params = Uri(
      scheme: 'mailto',
      path: 'NavFind@gmail.com',
    );

    if (await canLaunchUrl(params)) {
      await launchUrl(params);
    } else {
      throw 'Could not launch $params';
    }
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  //App Title & Background
                  const Text(
                    "NavFind",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold
                    )
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Text(
                      "NavFind is created to help commuters like you to find the fastest journey to your destination using bus and train. This app is to help you save time in found out the true duration of your trip and save you the trouble.",
                      style: TextStyle(
                        fontSize: 18
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  //Contact
                  const Text(
                    "Contact",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold
                    )
                  ),
                  ElevatedButton(
                    onPressed: (){
                      launchUrlString("tel://87968494");
                    }, 
                    child: const Text("Contact Us")
                  ),
                  ElevatedButton(
                    onPressed: (){
                      _launchEmail();
                    }, 
                    child: const Text("Email Us")
                  ),

                  const SizedBox(height: 20),
                  //App Title & Background
                  const Text(
                    "Developed By:",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold
                    )
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Text(
                      "Derrick Cheong",
                      style: TextStyle(
                        fontSize: 18
                      ),
                    ),
                  ),
                ],
              ),
            )
          )
        )
      )
    );
  }
}