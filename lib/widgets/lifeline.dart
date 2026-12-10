import 'package:flutter/material.dart';

Widget lifeLine({
  required String title,
  required IconData icon,
}) {
  return GestureDetector(
    onTap: () {
      print("LifeLine Taken");
    },
    child: Column(
      children: [
        CircleAvatar(child: Icon(icon), radius: 30),
        SizedBox(height: 5),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}
