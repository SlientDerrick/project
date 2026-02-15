import 'package:flutter/material.dart';
import 'data.dart';

class UpdatePage extends StatefulWidget{
  final UserData userData;
  const UpdatePage({super.key, required this.userData});

  @override
  State<UpdatePage> createState() => _UpdatePageState();
}

class _UpdatePageState extends State<UpdatePage>{
  //One Controller per textfield
  final TextEditingController _idEditingController = TextEditingController();
  final TextEditingController _pwdEditingController = TextEditingController();

  //Set a userdata & message to show the change
  late UserData currentUser;
  String _updateMessage = "";
  void updateUser(String id, String pwd) {
    setState(() {
      currentUser = UserData(
        id.isNotEmpty ? id : currentUser.email,
        pwd.isNotEmpty ? pwd : currentUser.pwd,
      );
    });
  }

  //Setup upon state activation
  @override
  void initState(){
    super.initState();
    _idEditingController.text = "";
    _pwdEditingController.text = "";
    currentUser = widget.userData;
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Profile"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Show update message if successful
                Text(
                  _updateMessage,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.green
                  ),
                ),
                
                //Show the current email address
                Align(
                  alignment: Alignment.topLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          'Current Email Address',
                          style: TextStyle(
                            fontSize: 15
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 2, 8, 8),
                        child: Text(
                          currentUser.email,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey[700]
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                
                //Text Fields for Update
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
                  )
                ),

                //Update Button
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: (){
                      if (_idEditingController.text.trim().isNotEmpty || _pwdEditingController.text.trim().isNotEmpty){
                        String id = _idEditingController.text;
                        String pwd = _pwdEditingController.text;
                        
                        for (int check = 0; check < userData.length; check++)
                        {
                          if (userData[check].email == widget.userData.email)
                          {
                            setState(() {
                              //Create a new user with updated values
                              userData[check] = UserData(
                                id.isNotEmpty ? id : userData[check].email,
                                pwd.isNotEmpty ? pwd : userData[check].pwd,
                              );

                              // Also update the currentUser to show changes
                              updateUser(id, pwd);
                              _updateMessage = "Update Successful!";
                            });
                          }
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('UPDATE')
                  )
                ),
              ]
            )
          )
        )
      )
    );
  }
}