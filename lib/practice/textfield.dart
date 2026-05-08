import 'package:flutter/material.dart';

class TextFieldScreen extends StatelessWidget {
  final TextEditingController emailText = TextEditingController();
  final TextEditingController passText = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("TextField Practice")),
        backgroundColor: const Color.fromARGB(255, 216, 148, 20),
      ),
      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Email Field
              TextField(
                keyboardType: TextInputType.phone,
                controller: emailText,
                decoration: InputDecoration(
                  hintText: "Enter Email",
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.deepOrange, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.remove_red_eye, color: Colors.orange),
                    onPressed: () {},
                  ),
                  prefixIcon: Icon(Icons.phone, color: Colors.blue),
                ),
              ),

              SizedBox(height: 15),

              // Password Field
              TextField(
                controller: passText,
                obscureText: true,
                obscuringCharacter: "*",
                decoration: InputDecoration(
                  hintText: "Enter Password",
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.deepOrange, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Button
              ElevatedButton(
                onPressed: () {
                  String uEmail = emailText.text;
                  String uPass = passText.text;

                  print("Email: $uEmail, Pass: $uPass");
                },
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
