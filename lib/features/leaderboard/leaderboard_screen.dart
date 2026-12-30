import 'package:flutter/material.dart';
import 'package:quizbit/features/core/session/profileSession.dart';
import 'package:quizbit/features/leaderboard/leaderboard_controller.dart';
import 'package:quizbit/models/profile_model.dart';
import 'package:quizbit/widgets/leader_row.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {

  final controller = LeaderboardController();

  ScrollController scrollController =ScrollController();

  Future<void> loadMore() async {
    await controller.loadMore();
    if (!mounted) return;
    setState(() {});
  }

  // Future<void> loadMoreLocal() async {
  //   if (lat == null || lng == null) return;
  //   await controller.loadLocal(lat: lat!, lng: lng!);
  //   if (!mounted) return;
  //   setState(() {});
  // }

  @override
    void initState(){
      super.initState();
      initData();
      scrollController.addListener((){
        if(scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200){
          loadMore();
        }
      });
    }
    initData() async{
      await controller.init();
      setState(() {
        print("LOADING");
        print(controller.top3);
      });
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Leaderboard")),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Global",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Local",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Friends",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: SizedBox(
              height: 220,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (controller.top3.length > 1)
                  Positioned(
                    left: 0,
                    bottom: 0,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.grey,
                              backgroundImage: NetworkImage(controller.top3[1].profile_pic_url),
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                child: Text("#2"),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black),
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          controller.top3[1].name,
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          "Rs ${controller.top3[1].money}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          controller.top3[1].game_title,
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (controller.top3.isNotEmpty)
                  Positioned(
                    top: 0,

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.grey,
                              backgroundImage: NetworkImage(controller.top3[0].profile_pic_url),
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                child: Text("#1"),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black),
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          controller.top3[0].name,
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          "Rs ${controller.top3[0].money}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          controller.top3[0].game_title,
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (controller.top3.length > 2)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.grey,
                              backgroundImage: NetworkImage(controller.top3[2].profile_pic_url),
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                child: Text("#3"),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black),
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                         controller.top3[2].name,
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          "Rs ${controller.top3[2].money}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                         controller.top3[2].game_title,
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 30),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: controller.users.length + (controller.hasMore ? 1 : 0),
              itemBuilder: (context, index){
                 // The extra last row is the loading spinner, not a user.
                 if (index == controller.users.length) {
                   return const Padding(
                     padding: EdgeInsets.all(16),
                     child: Center(child: CircularProgressIndicator()),
                   );
                 }
                 final user=controller.users[index];
                 return leaderRow(
                  imageUrl:
                      user.profile_pic_url,
                  rank: (index+4).toString(),
                  name: user.name,
                  amount: "Rs ${user.money}",
                  title: user.game_title,
                  isHighlighted: user.user_id== ProfileSession.profile?.user_id
                );
              },
              // children: [
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "345",
              //     name: "Rishit Raawt",
              //     amount: "RS 34,457",
              //     title: "Noob king",
              //     isHighlighted: true
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              //   leaderRow(
              //     imageUrl:
              //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
              //     rank: "4",
              //     name: "Lovers rock",
              //     amount: "RS 34,457",
              //     title: "Smoker noob",
              //   ),
              // ],
            ),
          ),
        ],
      ),
    );
  }
}
