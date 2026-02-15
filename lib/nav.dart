import 'package:flutter/material.dart';
import 'data.dart';
import 'home.dart';
import 'journey.dart';
import 'tickets.dart';
import 'profile.dart';

class BottomNav extends StatefulWidget{
  final UserData userData;
  const BottomNav({super.key, required this.userData});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav>{
  //Get the current index of the page
  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  
  //Pages & Titles to show based on index
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const HomePage(),
      JourneyPage(userData: widget.userData),
      TicketsPage(userData: widget.userData),
      ProfilePage(userData: widget.userData),
    ];
  }

  final List<Text> _titles = [
    const Text("NavFind"),
    const Text("Find your Journey"),
    const Text("Your Tickets"),
    const Text("Profile")
  ];

  //Shared page
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        //Show title based on index
        title: _titles.elementAt(_selectedIndex),
        centerTitle: true,
      ),
      //Show page based on index
      body: _pages.elementAt(_selectedIndex),
      //Bottom Nav
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Journey'),
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_number), label: 'Tickets'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}