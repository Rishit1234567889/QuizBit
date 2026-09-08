import 'package:flutter/material.dart';
import 'package:quizbit/widgets/custom_slideshow.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "QuizBit 1.0",
          style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
        ),
      ),

      body: Column(
        children: [
          CustomSlideshow(
            img_url: [
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTL5hzZfn98lCMNg1cQ9r3_M61AUCaCKhaXdCBz_ox_7g&s=10",
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-CmLlti0nDFW_iyulK55mDAwaCMW-NYAdDv5M2sWM0g&s=10",
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTL5hzZfn98lCMNg1cQ9r3_M61AUCaCKhaXdCBz_ox_7g&s=10",
            ],
          ),

          SizedBox(height: 30),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("This Week SuperStar ⭐", style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700),),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
                      ),
                    ),
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
                      ),
                    ),
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
                      ),
                    ),
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
