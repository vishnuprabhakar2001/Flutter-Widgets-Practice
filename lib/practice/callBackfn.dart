import 'package:flutter/material.dart';

class Callbackfn extends StatelessWidget {
  CallBack() {
    // This is a callback function that will be called when the button is pressed
    print("This is a callback function");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Callback Function Practice"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: ElevatedButton(child: Text("Click Me"), onPressed: CallBack),
    );
  }
}
