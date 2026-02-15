import 'package:flutter/material.dart';
import 'data.dart';
import 'success.dart';

class BuyPage extends StatefulWidget{
  final UserData userData;
  final Path pathData;
  const BuyPage({super.key, required this.userData ,required this.pathData});

  @override
  State<BuyPage> createState() => _BuyPageState();
}

class _BuyPageState extends State<BuyPage>{
  //For the selection of ticket type
  final TextEditingController _selectEditingController = TextEditingController();

  //For the ticket selection togglebutton
  final List<bool> _isSelected = [true, false];

  //Calculate the total
  double calculateTotal(String type)
  {
    if (type == "Return")
    {
      return widget.pathData.price*2;
    }
    else
    {
      return widget.pathData.price;
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text("Buy Tickets"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            //Show the selected path from Journey page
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
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    //Transport Type & Number
                    Row(
                      children: [
                        Icon(widget.pathData.icon),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                          child: Text(widget.pathData.vehicle),
                        ),
                      ]
                    ),

                    //Start time & End time
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        //Start time
                        Text(widget.pathData.startTime),
                                  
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
                        Text(widget.pathData.endTime),
                      ],
                    ),
                    const SizedBox(height: 10),

                    //First Stop Name & Duration
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.pathData.fromLocation),
                        Text(widget.pathData.duration)
                      ],
                    )
                  ]
                ),       
              )
            ),
            const SizedBox(height: 10),

            //Select ticket type
            const Text(
              "Select Ticket Type",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 10),
            ToggleButtons(
              constraints: const BoxConstraints(
                minHeight: 50,
                minWidth: 160,
              ),
              isSelected: _isSelected,
              onPressed: (index) {
                setState(() {
                  for (int buttonIndex = 0; buttonIndex < _isSelected.length; buttonIndex++)
                  {
                    if (buttonIndex == index)
                    {
                      _isSelected[buttonIndex] = true;  //Return
                      _selectEditingController.text = "Return";
                    }
                    else
                    {
                      _isSelected[buttonIndex] = false;  //One-way
                      _selectEditingController.text = "One-way";
                    }
                  }
                });
              },
              children: const [
                Text("One-way"),
                Text("Return")
              ], 
            ),
            const SizedBox(height: 20),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Ticket Price & Total
                Text(
                  "Ticket Price: \$${widget.pathData.price.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20
                  )
                ),
                const SizedBox(height: 20),
                Text(
                  "Total Price: \$${calculateTotal(_selectEditingController.text).toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20
                  )
                ),
                const SizedBox(height: 20),

                //Purchase Button
                SizedBox(
                  width: 200,
                  child: ElevatedButton(
                    onPressed: (){
                      String type = _selectEditingController.text;
                      String email = widget.userData.email;
                      //Get index from the path list
                      int index = pathData.indexWhere((p) =>
                        p.fromLocation == widget.pathData.fromLocation &&
                        p.toLocation == widget.pathData.toLocation &&
                        p.startTime == widget.pathData.startTime &&
                        p.endTime == widget.pathData.endTime &&
                        p.duration == widget.pathData.duration &&
                        p.price == widget.pathData.price);

                      ticketData.add(Ticket(email, type, index));
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => SuccessPage(userData: widget.userData))
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      'Purchase',
                      style: TextStyle(
                        fontSize: 20
                      ),
                    )
                  )
                ),
              ],
            )
          ]
        )
      )   
    );
  }
}