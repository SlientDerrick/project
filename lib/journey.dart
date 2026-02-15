import 'package:flutter/material.dart';
import 'data.dart';
import 'buy.dart';

class JourneyPage extends StatefulWidget{
  final UserData userData;
  const JourneyPage({super.key, required this.userData});

  @override
  State<JourneyPage> createState() => _JourneyPageState();
}

class _JourneyPageState extends State<JourneyPage>{
  //Controller for the Search Bars
  final TextEditingController _fromEditingController = TextEditingController();
  final TextEditingController _toEditingController = TextEditingController();

  @override
  void initState(){
    super.initState();
    _toEditingController.text = "";
    _fromEditingController.text = "";
  }

  //Toggle visibility of the path listview
  bool _isListVisible = false;
  String fromLocation = "";
  String toLocation = "";
  void _toggleListView(String from, String to)
  {
    setState(() {
      _isListVisible = true;
      fromLocation = from;
      toLocation = to;
    });
  }

  @override
  Widget build(BuildContext context)
  {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          //Search Bars & Button
          Expanded(
            flex: 1,
            child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
                child: Column(
                  children: [
                    //From Location Search
                    Autocomplete<String>(
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        // Show the list of locations to choose
                        final options = locationList;
                        if (textEditingValue.text.isEmpty) {
                          return options;
                        }
                        return options.where((String option) {
                          return option.toLowerCase().contains(
                            textEditingValue.text.toLowerCase(),
                          );
                        });
                      },
                      onSelected: (String selection) {
                        _fromEditingController.text = selection; // auto-fill field
                      },
                      fieldViewBuilder: (BuildContext context,
                          TextEditingController textEditingController,
                          FocusNode focusNode,
                          VoidCallback onFieldSubmitted) {
                        return TextField(
                          controller: textEditingController,
                          focusNode: focusNode,
                          decoration: const InputDecoration(
                            hintText: "From",
                            hintStyle: TextStyle(color: Colors.blue),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.blue),
                              borderRadius: BorderRadius.all(Radius.circular(5)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.blue),
                              borderRadius: BorderRadius.all(Radius.circular(5)),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),

                    //To Location Search
                    Autocomplete<String>(
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        // Show the list of locations to choose
                        final options = locationList;
                        if (textEditingValue.text.isEmpty) {
                          return options;
                        }
                        return options.where((String option) {
                          return option.toLowerCase().contains(
                            textEditingValue.text.toLowerCase(),
                          );
                        });
                      },
                      onSelected: (String selection) {
                        _toEditingController.text = selection; // auto-fill field
                      },
                      fieldViewBuilder: (BuildContext context,
                          TextEditingController textEditingController,
                          FocusNode focusNode,
                          VoidCallback onFieldSubmitted) {
                        return TextField(
                          controller: textEditingController,
                          focusNode: focusNode,
                          decoration: const InputDecoration(
                            hintText: "To",
                            hintStyle: TextStyle(
                              color: Colors.blue,
                            ),
                            border: InputBorder.none,
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.blue),
                              borderRadius: BorderRadius.all(Radius.circular(5)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.blue),
                              borderRadius: BorderRadius.all(Radius.circular(5)),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 5),

                    //Search Button
                    SizedBox(
                      width: 100,
                      child: ElevatedButton(
                        onPressed: (){
                          if (_fromEditingController.text.trim().isNotEmpty && _toEditingController.text.trim().isNotEmpty){
                            String fromLocation = _fromEditingController.text;
                            String toLocation = _toEditingController.text;

                            _toggleListView(fromLocation, toLocation);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('SEARCH')
                      )
                    ),
                  ]
                )
              ) 
          ),

          //ListView of the paths
          Visibility(
            visible: _isListVisible,
            child: Expanded(
              flex: 2,
              child: ListView.builder(
                itemCount: pathData.length,
                itemBuilder: (context, index){
                  final path = pathData[index];

                  //Check that the path exists in the data.dart, send empty if it does not match
                  if (path.fromLocation == fromLocation && path.toLocation == toLocation)
                  {
                    //Path Design
                    return Container(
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
                                Icon(path.icon),
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                                  child: Text(path.vehicle),
                                ),
                                const SizedBox(width: 150),
                                //Buy Ticket Button
                                SizedBox(
                                  height: 30,
                                  width: 100,
                                  child: ElevatedButton(
                                    onPressed: (){
                                      Navigator.push(
                                        context, 
                                        MaterialPageRoute(builder: (context) => 
                                        BuyPage(userData: widget.userData, pathData: pathData[index],))
                                      );
                                    }, 
                                    child: const Text("Get Ticket")
                                  )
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
              ),
              
            )
          )
        ]        
      )
    );       
  }
}