import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Card Practice"),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔹 1. Simple Card
            Card(
              margin: EdgeInsets.all(10),
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Text("Simple Card"),
              ),
            ),

            // 🔹 2. Card with elevation (shadow)
            Card(
              margin: EdgeInsets.all(10),
              elevation: 10,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Text("Card with Elevation"),
              ),
            ),

            // 🔹 3. Card with rounded corners
            Card(
              margin: EdgeInsets.all(10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 8,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Text("Rounded Corner Card"),
              ),
            ),

            // 🔹 4. Card with color
            Card(
              margin: EdgeInsets.all(10),
              color: Colors.lightBlue.shade100,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Text("Colored Card"),
              ),
            ),

            // 🔹 5. Card with ListTile (Most Important)
            Card(
              margin: EdgeInsets.all(10),
              elevation: 5,
              child: ListTile(
                leading: Icon(Icons.person),
                title: Text("Vishnu"),
                subtitle: Text("Data Analyst"),
                trailing: Icon(Icons.arrow_forward),
              ),
            ),

            // 🔹 6. Card with Image + Text
            Card(
              margin: EdgeInsets.all(10),
              elevation: 5,
              child: Column(
                children: [
                  Image.network(
                    "https://picsum.photos/200/100",
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text("Card with Image"),
                  ),
                ],
              ),
            ),

            // 🔹 7. Clickable Card
            Card(
              margin: EdgeInsets.all(10),
              elevation: 5,
              child: InkWell(
                onTap: () {
                  print("Card Clicked");
                },
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("Clickable Card"),
                ),
              ),
            ),

            // 🔹 8. Card with Button (Real UI)
            Card(
              margin: EdgeInsets.all(10),
              elevation: 5,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  children: [
                    Text(
                      "Product Name",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text("Price: ₹999"),
                    SizedBox(height: 10),
                    ElevatedButton(onPressed: () {}, child: Text("Buy Now")),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
