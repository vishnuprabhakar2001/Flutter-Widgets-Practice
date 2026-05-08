import 'package:flutter/material.dart';

class AppStyles {
  // 🔹 Small Text
  static TextStyle textStyleSmall() {
    return TextStyle(fontSize: 12, color: Colors.black);
  }

  // 🔹 Medium Text
  static TextStyle textStyleMedium() {
    return TextStyle(fontSize: 16, color: Colors.black);
  }

  // 🔹 Large Bold Text
  static TextStyle textStyleLarge() {
    return TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    );
  }

  // 🔹 Italic Text
  static TextStyle textStyleItalic() {
    return TextStyle(
      fontSize: 16,
      fontStyle: FontStyle.italic,
      color: Colors.black,
    );
  }
}

// 🔹 Common Colors (optional but useful)
class AppColors {
  static const Color primaryColor = Colors.orange;
  static const Color secondaryColor = Colors.blue;
  static const Color textColor = Colors.black;
}
