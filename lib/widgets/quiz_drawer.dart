import 'package:flutter/material.dart';
import 'package:quizbit/widgets/lifeline.dart';
import 'package:quizbit/widgets/prize_tile.dart';

class QuizDrawer extends StatefulWidget {
  const QuizDrawer({super.key});

  @override
  State<QuizDrawer> createState() => _QuizDrawerState();
}

class _QuizDrawerState extends State<QuizDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          SizedBox(height: 100),
          Center(
            child: Text(
              "LifeLine",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
          ),

          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              lifeLine(title: "Audience \nPoll", icon: Icons.people),
              lifeLine(title: "Double \nDip", icon: Icons.double_arrow),
              lifeLine(title: "Ask the \nExpert", icon: Icons.smart_toy),
              lifeLine(title: "Change \nQuestion", icon: Icons.question_answer),
            ],
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(thickness: 3, indent: 20, endIndent: 20),
          ),

          Center(
            child: Text(
              "PRIZES",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
          ),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              physics: BouncingScrollPhysics(),
              children: [
                prizeTile(price: "Rs. 7 Crore"),
                prizeTile(price: "Rs. 5 Crore"),
                prizeTile(price: "Rs. 3 Crore"),
                prizeTile(price: "Rs. 1 Crore"),
                prizeTile(price: "Rs. 50,00,000"),
                prizeTile(price: "Rs. 25,00,000"),
                prizeTile(price: "Rs. 12,50,000"),
                prizeTile(price: "Rs. 7,20,000"),
                prizeTile(price: "Rs. 6,40,000", active: true),
                prizeTile(price: "Rs. 3,20,000"),
                prizeTile(price: "Rs. 1,60,000"),
                prizeTile(price: "Rs. 80,000"),
                prizeTile(price: "Rs. 40,000"),
                prizeTile(price: "Rs. 20,000"),
                prizeTile(price: "Rs. 10,000"),
                prizeTile(price: "Rs. 5,000"),
              ],
            ),
          ),
          SizedBox(height: 50,),
        ],
      ),
    );
  }
}
