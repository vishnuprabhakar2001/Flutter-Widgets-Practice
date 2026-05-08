import 'package:flutter/material.dart';

class AppSplittingIntoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("App Splitting into Widget"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: Container(
        child: Column(
          children: [
            CatItems(),
            SubWidget(),
            ItemBox("Item 1"),
            CircleWidget(),
          ],
        ),
      ),
    );
  }
}

class CatItems extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: Colors.purple,

      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          itemBox("Cat 1"),
          itemBox("Cat 2"),
          itemBox("Cat 3"),
          itemBox("Cat 4"),
          itemBox("Cat 5"),
        ],
      ),
    );
  }

  Widget itemBox(String text) {
    return Container(
      width: 100,
      margin: EdgeInsets.all(8),
      color: Colors.white,
      child: Center(child: Text(text)),
    );
  }
}

class ItemBox extends StatelessWidget {
  final String text;

  ItemBox(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: EdgeInsets.all(8),
      color: Colors.white,
      child: Center(child: Text(text)),
    );
  }
}

class SubWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: Colors.purple,

      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          item("Item 1"),
          item("Item 2"),
          item("Item 3"),
          item("Item 4"),
          item("Item 5"),
        ],
      ),
    );
  }

  Widget item(String name) {
    return Container(
      width: 80,
      margin: EdgeInsets.all(8),
      color: Colors.white,
      child: Center(child: Text(name)),
    );
  }
}

class CircleWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: EdgeInsets.all(10),

      child: GridView.count(
        crossAxisCount: 3, // 3 items in one row
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,

        children: [
          circle(Colors.red),
          circle(Colors.blue),
          circle(Colors.green),
          circle(Colors.yellow),
          circle(Colors.orange),
          circle(Colors.purple),
        ],
      ),
    );
  }

  Widget circle(Color color) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
