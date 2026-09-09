import 'package:flutter/material.dart';
import 'package:quizbit/widgets/custom_slideshow.dart';
import 'package:quizbit/widgets/quiz_item.dart';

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

      body: SingleChildScrollView(
        child: Column(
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
                  Text(
                    "This Week SuperStar ⭐",
                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700),
                  ),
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

            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Weekly Dhamaka 💥",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextButton(onPressed: () {}, child: Text("More")),
                    ],
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 270,
                    child: ListView.separated(
                      itemCount: 15,
                      separatorBuilder: (context, index) {
                        return SizedBox(width: 10);
                      },
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return QuizItem(
                          title: "Maharo Rajathan",
                          coverimgUrl:
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZ5Ys2IZn1CPtSfWK9ObAgWYIKCCMiYu4h0i3Jt8N-qA&s=10",
                          entryFees: 4000,
                          level: 2,
                          playCount: 4000,
                          prizeMoney: 12000,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Latest Quiz ⚡",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextButton(onPressed: () {}, child: Text("More")),
                    ],
                  ),

                  SizedBox(height: 10),

                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                    elevation: 8,
                    child: Container(
                      height: 140,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3fRdoJJaUmtMA-hNWEzIPNwCOSx65ek1eLygoCTzYlg&s=10",
                          ),
                        ),
                      ),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.black38,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            width: double.infinity,
                            height: double.infinity,
                          ),

                          Positioned(
                            top: 40,
                            bottom: 30,
                            left: 10,
                            right: 10,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "New Desktop\nWallpapers",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () {},
                                  child: Text("Play"),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Most Played ❤️",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextButton(onPressed: () {}, child: Text("More")),
                    ],
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 270,
                    child: ListView.separated(
                      itemCount: 15,
                      separatorBuilder: (context, index) {
                        return SizedBox(width: 10);
                      },
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return QuizItem(
                          title: "The Scene",
                          coverimgUrl:
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsK57aSsCLWqyrfikSSd_0uzCWXo_zVxexnIqae9zqYg&s=10",
                          entryFees: 3500,
                          level: 1,
                          playCount: 3465,
                          prizeMoney: 450000,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Want Any Specific Quiz ?",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                    elevation: 8,
                    child: Container(
                      height: 180,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                            "https://media.istockphoto.com/id/1403848173/vector/vector-online-chatting-pattern-online-chatting-seamless-background.jpg?s=612x612&w=0&k=20&c=W3O15mtJiNlJuIgU6S9ZlnzM_yCE27eqwTCfXGYwCSo=",
                          ),
                        ),
                      ),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.black38,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            width: double.infinity,
                            height: double.infinity,
                          ),

                          Positioned(
                            top: 20,
                            bottom: 20,
                            left: 10,
                            right: 10,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Submit Your Topic",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                SizedBox(height: 5,),
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "Space Exploration",
                                    filled: true,
                                    fillColor: Colors.grey.shade200,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 16
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide.none,
                                    )
                                  ),
                                ),

                                SizedBox(height: 10,),
                                Text("We will bring that quiz for you",style: TextStyle(fontWeight: FontWeight.w400,
                                fontSize: 14,color: Colors.black),),
                                
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 50,),

            Divider(),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                          children: [
                              Text("MADE WITH",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                      SizedBox(width: 4,),
                      Icon(Icons.favorite,color: Colors.red,size: 18,),
                      SizedBox(width: 4,),
                      Text("BY",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                          ],
                      ),

                    Text("Version 1.0.0")  
                    ],
                  ),

                  SizedBox(height: 5,),
                  CircleAvatar(backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10"),radius: 45,),


                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("Stay in Touch",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
            SizedBox(height: 12,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.access_alarm_outlined),
                Icon(Icons.access_alarm_outlined),
                Icon(Icons.access_alarm_outlined),
                Icon(Icons.access_alarm_outlined),
                Icon(Icons.access_alarm_outlined),
                Icon(Icons.access_alarm_outlined),
              ],
            ),

            SizedBox(height: 30,),
          ],
        ),
      ),
    );
  }
}
