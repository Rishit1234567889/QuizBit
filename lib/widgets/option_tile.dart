import 'package:flutter/material.dart';
import 'package:quizbit/features/quizResult/quiz_result_screen.dart';

Widget optionTile({
  required BuildContext context,
  required String optionText,
  required Color background,
  Color? borderColor,
  bool showLock = false,
}) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => QuizResultScreen()),
      );
    },
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(30),
        border: borderColor == null ? Border.all(color: Colors.black,width:1.5) : Border.all(color: borderColor),
      ),
    
      child: Row(
        children: [
          Expanded(
            child: Text(
              optionText,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
          if (showLock) Icon(Icons.lock, color: Colors.black54),
        ],
      ),
    ),
  );
}
