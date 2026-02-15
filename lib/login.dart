import 'package:flutter/material.dart';
import 'nav.dart';
import 'data.dart';
import 'register.dart';

class LoginPage extends StatefulWidget{
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>{
  //One Controller per textfield
  final TextEditingController _idEditingController = TextEditingController();
  final TextEditingController _pwdEditingController = TextEditingController();
  
  //Setup upon state activation
  @override
  void initState(){
    super.initState();
    _idEditingController.text = "";
    _pwdEditingController.text = "";
  }

  //Login Page
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Login"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Login Text Fields
                const Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    'Hello! Please login.',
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

                //Login Button
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: (){
                      if (_idEditingController.text.trim().isNotEmpty && _pwdEditingController.text.trim().isNotEmpty){
                        String id = _idEditingController.text;
                        String pwd = _pwdEditingController.text;
                        
                        //Check that there is an account based on the textfield inputs
                        bool accountExist = userData.any((userData) => userData.email == id && userData.pwd == pwd);
                        if (accountExist)
                        {
                          Navigator.push(
                            context, 
                            MaterialPageRoute(builder: (context) => BottomNav(userData: UserData(id, pwd),),)
                          ).then((value) {
                            //Clear text in textfield after user go to Home Page
                            _idEditingController.clear();
                            _pwdEditingController.clear();
                          });
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('LOGIN')
                  )
                ),

                //Register Button
                const SizedBox(height: 40),
                const Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    "Don't have an account? Register here.",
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
                        MaterialPageRoute(builder: (context) => const RegisterPage(),)
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('REGISTER')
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