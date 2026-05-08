import "package:flutter/material.dart";
import 'package:intl/intl.dart';

class CurrentDateTimeScreen extends StatefulWidget {
  @override
  State<CurrentDateTimeScreen> createState() => _CurrentDateTimeScreenState();
}

class _CurrentDateTimeScreenState extends State<CurrentDateTimeScreen> {
  String currentTime = DateTime.now().toString();

  void updateTime() {
    setState(() {
      currentTime = DateTime.now().toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Current Date & Time"),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Container(
          width: 250,
          height: 200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Current Date & Time:${DateFormat("yMMMMd").format(DateTime.parse(currentTime))}",
                style: TextStyle(fontSize: 18),
              ),

              SizedBox(height: 20),

              ElevatedButton(onPressed: updateTime, child: Text("Refresh")),
            ],
          ),
        ),
      ),
    );
  }
}
