import 'package:flutter/material.dart';
import 'login.dart';
import 'data.dart';

class RegisterPage extends StatefulWidget{
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>{
  //One Controller per textfield
  final TextEditingController _idEditingController = TextEditingController();
  final TextEditingController _pwdEditingController = TextEditingController();

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Registeration"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Register Text Fields
                const Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    'Please enter your details to register.',
                    style: TextStyle(
                      fontSize: 20
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextField(
                    decoration:  const InputDecoration(
                      hintText: "Email Address",
                      hintStyle: TextStyle(
                        color: Colors.blue,
                      ),
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blue),
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.yellow),
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                    controller: _idEditingController,
                  )
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextField(
                    decoration:  const InputDecoration(
                      hintText: "Password",
                      hintStyle: TextStyle(
                        color: Colors.blue,
                      ),
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blue),
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.yellow),
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                    controller: _pwdEditingController,
                    obscureText: true,
                  )
                ),

                //Register Button
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: (){
                      if (_idEditingController.text.trim().isNotEmpty && _pwdEditingController.text.trim().isNotEmpty){
                        String id = _idEditingController.text;
                        String pwd = _pwdEditingController.text;

                        //Add the new account to the UserData list
                        userData.add(UserData(id, pwd));
                        Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => const LoginPage(),)
                        ).then((value) {
                          //Clear text in textfield after user go to Login Page
                          _idEditingController.clear();
                          _pwdEditingController.clear();
                        });
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('REGISTER')
                  )
                ),

                //Register Button
                const SizedBox(height: 40),
                const Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    "Have an account? Login here.",
                    style: TextStyle(
                      fontSize: 20
                    ),
                  ),
                ),
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: (){
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => const LoginPage(),)
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('LOGIN')
                  )
                ),
              ],
            )
          ),
        )
      ),
    );
  }
}