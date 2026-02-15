import 'package:flutter/material.dart';
import 'about.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>{
  //Home Page
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Welcome to NavFind!",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                "Use the 'Journey' to find your journey. You can also use the 'Ticket' to see what you have brought.",
                style: TextStyle(
                  fontSize: 20
                ),
              ),
            ),     
            const SizedBox(height: 30),
            Container(
              height: 130,
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black
                ),
                borderRadius: BorderRadius.circular(10)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Want to know more about us?",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 30,
                    width: 100,
                    child: ElevatedButton(
                      onPressed: (){
                        Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => const AboutPage()
                        ));
                      }, 
                      child: const Text("About Us")
                    )
                  )
                ]
              ),
            )
          ],
        )
      ),
    );
  }
}