import 'package:flutter/material.dart';

class Gridview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var arrColors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.orange,
      Colors.purple,
      Colors.cyan,
      Colors.pink,
      Colors.brown,
      Colors.grey,
      Colors.indigo,
      Colors.lime,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("Gridview Practice"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: GridView.builder(
        itemCount: arrColors.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return Container(color: arrColors[index]);
        },
      ),

      // Column(
      //   children: [
      //     // Container(
      //     //   height: 250,
      //     //   child: GridView.count(
      //     //     crossAxisSpacing: 10,
      //     //     mainAxisSpacing: 10,

      //     //     crossAxisCount: 4,
      //     //     children: [
      //     //       Container(color: arrColors[0]),
      //     //       Container(color: arrColors[1]),
      //     //       Container(color: arrColors[2]),
      //     //       Container(color: arrColors[3]),
      //     //       Container(color: arrColors[4]),
      //     //       Container(color: arrColors[5]),
      //     //       Container(color: arrColors[6]),
      //     //       Container(color: arrColors[7]),
      //     //       Container(color: arrColors[8]),
      //     //       Container(color: arrColors[9]),
      //     //       Container(color: arrColors[10]),
      //     //       Container(color: arrColors[11]),
      //     //     ],
      //     //   ),
      //     // ),
      //     // Container(height: 100),

      //     // Container(
      //     //   height: 250,
      //     //   child: GridView.extent(
      //     //     crossAxisSpacing: 10,
      //     //     mainAxisSpacing: 10,
      //     //     maxCrossAxisExtent: 100,
      //     //     children: [
      //     //       Container(color: arrColors[0]),
      //     //       Container(color: arrColors[1]),
      //     //       Container(color: arrColors[2]),
      //     //       Container(color: arrColors[3]),
      //     //       Container(color: arrColors[4]),
      //     //       Container(color: arrColors[5]),
      //     //       Container(color: arrColors[6]),
      //     //       Container(color: arrColors[7]),
      //     //       Container(color: arrColors[8]),
      //     //       Container(color: arrColors[9]),
      //     //       Container(color: arrColors[10]),
      //     //       Container(color: arrColors[11]),
      //     //     ],
      //     //   ),
      //     // ),
      //   ],
      // ),
    );
  }
}
