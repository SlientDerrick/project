import 'package:flutter/material.dart';
import 'data.dart';

class TicketsPage extends StatefulWidget{
  final UserData userData;
  const TicketsPage({super.key, required this.userData});

  @override
  State<TicketsPage> createState() => _TicketsPageState();
}

class _TicketsPageState extends State<TicketsPage>{
  @override
  Widget build(BuildContext context)
  {
    return SafeArea(
      child: ListView.builder(
        itemCount: ticketData.length,
        itemBuilder: (context, index){
          final ticket = ticketData[index];

          if (ticket.email == widget.userData.email)
          {
            final path = pathData[ticket.index];
            return Container(
              height: 150,
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black
                ),
                borderRadius: BorderRadius.circular(10)
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    //Transport Type & Number
                    Row(
                      children: [
                        Icon(path.icon),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                          child: Text(path.vehicle),
                        ),
                        const SizedBox(width: 200),
                        Text(
                          ticket.type
                        )
                      ],
                    ),

                    //Start time & End time
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        //Start time
                        Text(path.startTime),
                                  
                        //Path Line (Circle-Line-Circle)
                        const SizedBox(width: 10),
                        Container(
                          height: 30,
                          width: 10,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.black
                            )
                          ),
                        ),
                        Container(
                          height: 1,
                          width: 230,
                          color: Colors.black,
                        ),
                        Container(
                          height: 30,
                          width: 10,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.black
                            )
                          ),
                        ),
                        const SizedBox(width: 10),

                        //End time
                        Text(path.endTime),
                      ],
                    ),
                    const SizedBox(height: 10),

                    //First Stop Name & Duration
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(path.fromLocation),
                        Text(path.duration)
                      ],
                    ),
                    const SizedBox(height: 7),
                    //Delete Button
                    SizedBox(
                      height: 30,
                      width: 100,
                      child: ElevatedButton(
                        onPressed: (){
                          showDialog(
                            context: context, 
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: const Text("Are you Sure?"),
                                content: const Text("This action will delete this ticket."),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      setState(() {
                                        ticketData.removeAt(index);
                                      });
                                      Navigator.of(context).pop(); // closes the dialog
                                    },
                                    child: const Text("Yes"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop(); // closes the dialog
                                    },
                                    child: const Text("No"),
                                  ),
                                ],

                              );
                            }
                          );         
                        }, 
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red
                        ),
                        child: const Text("Delete")
                      )
                    )
                  ]
                ),
              )
            );
          }
          else
          {
            return Container();
          }
        }
      )
    );
  }
}