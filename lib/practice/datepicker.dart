import 'package:flutter/material.dart';

class Datepicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ListView Practice"),
        backgroundColor: Colors.orange,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Select Date", style: TextStyle(fontSize: 25)),
            ElevatedButton(
              onPressed: () async {
                DateTime? DatePicked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2021),
                  lastDate: DateTime(2027),
                );

                if (DatePicked != null) {
                  print(
                    "Selected Date: ${DatePicked.day}-${DatePicked.month}-${DatePicked.year}",
                  );
                }
              },
              child: Text("Choose Date"),
            ),
            ElevatedButton(
              onPressed: () async {
                TimeOfDay? pickedTime = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                  initialEntryMode: TimePickerEntryMode.input,
                );
                if (pickedTime != null) {
                  print("Selected Time: ${pickedTime.format(context)}");
                }
              },
              child: Text('Choose Time'),
            ),
          ],
        ),
      ),
    );
  }
}
