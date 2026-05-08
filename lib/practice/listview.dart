import 'package:flutter/material.dart';

class ListViewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var arrNames = ["John", "Jane", "Doe", "Smith", "Alex", "Chris"];

    return Scaffold(
      appBar: AppBar(
        title: Text("ListView Practice"),
        backgroundColor: Colors.orange,
      ),

      body: Column(
        children: [
          // 🔹 1. Simple ListView
          Padding(padding: EdgeInsets.all(10), child: Text("Simple ListView")),

          SizedBox(
            height: 100,
            child: ListView(
              children: [Text("Item 1"), Text("Item 2"), Text("Item 3")],
            ),
          ),

          Divider(),

          // 🔹 2. ListView.builder (MOST IMPORTANT)
          Padding(padding: EdgeInsets.all(10), child: Text("ListView.builder")),

          Expanded(
            child: ListView.builder(
              itemCount: arrNames.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.person),
                  title: Text(arrNames[index]),
                  subtitle: Text("Index: $index"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
