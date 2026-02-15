import 'package:flutter/material.dart';
import 'nav.dart';
import 'data.dart';

class SuccessPage extends StatefulWidget{
  final UserData userData;
  const SuccessPage({super.key, required this.userData});

  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Successful"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Ticket Purchase Successfully!",
              style: TextStyle(
                fontSize: 25
              ),
            ),
            SizedBox(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => BottomNav(userData: widget.userData))
                  );
                },
                child: const Text("Return Home"),
              )
            )
          ],
        )
      )
    );
  }
}