import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local Transport Scheduler',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Local Transport Scheduler',
            style: TextStyle(fontSize: 20, letterSpacing: 4),
          ),
          backgroundColor: const Color.fromARGB(255, 179, 212, 255),
        ),
        body: ListView(
          children: [
            TransportItem(
                transportName: 'City Bus',
                imageUrl: 'assets/citybus.jpeg',
                fare: 25),
            TransportItem(
                transportName: 'Metro Train',
                imageUrl: 'assets/metro.jpeg',
                fare: 50),
            TransportItem(
                transportName: 'Auto Rickshaw',
                imageUrl: 'assets/autorick.jpeg',
                fare: 30),
            TransportItem(
                transportName: 'Taxi Service',
                imageUrl: 'assets/taxi.jpeg',
                fare: 150),
            TransportItem(
                transportName: 'Local Passenger Train',
                imageUrl: 'assets/localtrain.jpeg',
                fare: 15),
          ],
        ),
      ),
    );
  }
}

class TransportItem extends StatelessWidget {
  final String transportName, imageUrl;
  final double fare;

  TransportItem(
      {super.key,
      required this.transportName,
      required this.imageUrl,
      required this.fare});

  final inrFormat = NumberFormat.currency(
      locale: 'en_IN', symbol: '₹', decimalDigits: 2);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 1,
      color: Colors.white,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            color: Colors.grey[200],
            width: 150,
            height: 150,
            child:
                Image.asset(imageUrl, width: 110, height: 100, fit: BoxFit.cover),
          ),
          SizedBox(width: 10),

          // Text and Button Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                transportName,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 20),
              Text(
                "Fare: ${inrFormat.format(fare)}",
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                ),
                child: Text('Schedule'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
