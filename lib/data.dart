import 'package:flutter/material.dart';

//User Personal Data
class UserData{
  final String email;
  final String pwd;

  UserData(this.email, this.pwd);
}

final List<UserData> userData = [
  UserData('derrick@gmail.com', 'derrick123'),
  UserData('test1@gmail.com', 'password')
];

//Location Paths
class Path{
  final String fromLocation;
  final String toLocation;
  final String startTime;
  final String endTime;
  final String duration;
  final double price;
  final String vehicle;
  final IconData icon;

  Path(this.fromLocation, this.toLocation, this.startTime, 
  this.endTime, this.duration, this.price, this.vehicle, this.icon);
}

final List<Path> pathData = [
  Path("Blk 348B", "Yishun Int", "12:12", "12:26", "14 mins", 1.4, "Bus 103", Icons.directions_bus),
  Path("Blk 348B", "Yishun Int", "13:12", "13:26", "14 mins", 1.4, "Bus 103", Icons.directions_bus),
  Path("Blk 348B", "Yishun Int", "14:12", "14:26", "14 mins", 1.4, "Bus 103", Icons.directions_bus),
  Path("Blk 118B", "Yishun Int", "15:12", "15:24", "12 mins", 1.2, "Bus 965", Icons.directions_bus),
  Path("Yishun", "Yio Chu Kang", "16:44", "17:00", "17 mins", 1.4, "MRT", Icons.directions_train),
];

//Location
final List<String> locationList = [
  "Blk 348B",
  "Yishun Int",
  "Blk 118B",
  "Yishun",
  "Yio Chu Kang"
];

//Bought tickets
class Ticket{
  final String email;
  final String type;
  final int index;

  Ticket(this.email, this.type, this.index);
}

final List<Ticket> ticketData = [
  Ticket('test1@gmail.com', 'One-Way', 1),
  Ticket('test1@gmail.com', 'Return', 2),
  Ticket('derrick@gmail.com', 'One-Way', 1),
];