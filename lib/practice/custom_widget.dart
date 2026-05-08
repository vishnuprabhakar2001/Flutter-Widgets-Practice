import 'package:flutter/material.dart';
import 'package:flutter_app1/widgets/rounded_button.dart';

class CustomWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Custom Widget Practice"),
        backgroundColor: Colors.orange,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              child: RoundedButton(
                btnName: "Play",
                icon: Icons.play_arrow,
                callBack: () {
                  print("Play button pressed");
                },
                textStyle: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            Container(
              width: 120,
              child: RoundedButton(
                btnName: "Play",
                icon: Icons.play_arrow,
                callBack: () {
                  print("Play button pressed");
                },
                bgColor: Colors.green,
                textStyle: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
