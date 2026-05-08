import 'package:flutter/material.dart';
import 'practice/textfield.dart'; // 👈 import your practice file
import 'practice/card.dart';
import 'practice/listview.dart';
import 'package:flutter_app1/ui_helper/util.dart';
import 'practice/current_date_time.dart';
import 'practice/datepicker.dart';
import 'practice/gridview.dart';
import 'practice/callBackfn.dart';
import 'practice/app_splitting_into_widget.dart';
import 'practice/stack.dart';
import 'practice/custom_widget.dart';

void main() {
  runApp(FlutterApp());
}

class FlutterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        textTheme: TextTheme(
          headlineSmall: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          headlineLarge: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),

      // 👇 JUST CHANGE THIS LINE WHEN PRACTICING NEW WIDGET
      home: CustomWidget(),
    );
  }
}
