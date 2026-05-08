import 'package:flutter/material.dart';

class StackWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Stack Practice"),
        backgroundColor: Colors.orange,
      ),

      body: Container(
        width: 300,
        height: 300,
        child: Stack(
          children: [
            Container(height: 200, width: 200, color: Colors.red),
            Positioned(
              top: 50,
              left: 50,
              bottom: 50,
              right: 50,
              child: Container(height: 150, width: 150, color: Colors.green),
            ),
            Container(height: 100, width: 100, color: Colors.blue),
          ],
        ),
      ),
    );
  }
}
