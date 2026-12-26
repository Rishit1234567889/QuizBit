import 'package:flutter/material.dart';
import 'package:quizbit/features/core/service/%20authgate_service.dart';
import 'package:quizbit/features/quiz/question_model.dart';
import 'package:quizbit/models/quiz_model.dart';
import 'package:quizbit/features/quiz/quiz_screen.dart';
import 'package:quizbit/widgets/chip.dart';
import 'package:quizbit/widgets/quiz_item.dart';
import 'package:quizbit/widgets/rating_item.dart';

class QuizDetailScreen extends StatefulWidget {
  QuizModel quizModel;
  QuizDetailScreen({super.key, required this.quizModel});

  @override
  State<QuizDetailScreen> createState() => _QuizDetailScreenState();
}

class _QuizDetailScreenState extends State<QuizDetailScreen> {
  // final AuthController _authController=AuthController();
  // bool isLoading =false;
  // String? err;

  // Future<void> _signUp()async{
  //   setState(() {
  //     isLoading=true;
  //     err=null;
  //   });
  //   bool success= await _authController.signUp("rishitrawat41203@gmail.com", "password");

  //   setState(() {
  //     isLoading=false;
  //     err=_authController.errorMessage;
  //   });
  //   if (success){
  //        Navigator.push(context, MaterialPageRoute(builder: (context) => QuizScreen(
  //             questionModel: QuestionModel(question: "What is the capital of india", option1: "New Delhi", option2: "Surat", option3: "Kolkata", option4: "Bangalore", correctOpt: "New Delhi", questionImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZ5Ys2IZn1CPtSfWK9ObAgWYIKCCMiYu4h0i3Jt8N-qA&s=10", queMoney: 20000),
  //           )));
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final quizModel = widget.quizModel;
    return Scaffold(
      bottomNavigationBar: Container(
        child: SizedBox(
          height: 65,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AuthgateService(
                    nextScreen: QuizScreen(
                      questionModel: QuestionModel(
                        question: "What is the capital of india",
                        option1: "New Delhi",
                        option2: "Surat",
                        option3: "Kolkata",
                        option4: "Bangalore",
                        correctOpt: "New Delhi",
                        questionImageUrl:
                            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZ5Ys2IZn1CPtSfWK9ObAgWYIKCCMiYu4h0i3Jt8N-qA&s=10",
                        queMoney: 20000,
                      ),
                    ),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightBlueAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),

            child: Text(
              "START",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        ),
      ),
      backgroundColor: Colors.white70,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            actions: [
              Container(
                margin: EdgeInsets.only(right: 20),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white.withOpacity(0.9),
                ),
                child: Text(
                  quizModel.level == 3
                      ? "hard"
                      : quizModel.level == 2
                      ? "Medium"
                      : quizModel.level == 1
                      ? "Easy"
                      : "Easy",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
            backgroundColor: const Color.fromARGB(255, 19, 105, 148),
            pinned: true,
            expandedHeight: 220,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              centerTitle: false,
              expandedTitleScale: 1.5,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    quizModel.title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.people, size: 15, color: Colors.white),
                      SizedBox(width: 5),
                      Text(
                        "${quizModel.playCount} People Played This",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              background: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(quizModel.coverImageUrl),
                      ),
                    ),
                  ),

                  Positioned(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black87],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    surfaceTintColor: Colors.indigoAccent,
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Entry Fees",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            "Rs. ${quizModel.entryFee}",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(quizModel.description, style: TextStyle(fontSize: 18)),

                  SizedBox(height: 15),

                  Wrap(
                    children: quizModel.categories.map((i) {
                      return CustomChip(chipName: i);
                    }).toList(),
                  ),

                  SizedBox(height: 10),

                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "You may like 💙",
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
                                quizModel: QuizModel(
                                  title: "Maharo Rajathan",
                                  coverImageUrl:
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5tOBvClqGU5NihEbq7NhNLekh4Fyj47Pxxnk7pECbOcj1sDzSWnLtNPMX&s=10",
                                  verticalThmbUrl:
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS49qu5W9vTgkVRdnk8v2lIotLmaH3FBwxjm6UuSQrWrJt68iwlSnkkfrAP&s=10",
                                  entryFee: 6999,
                                  level: 2,
                                  playCount: 1234,
                                  prizeMoney: 12000,
                                  description:
                                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incidid sad fsad asd fasd fasd fasd fasd fasf asdf as a cing elit. Sed do eiusmod tempor incidid sad fsad asd fasd fasd fasd fasd fasf asdf as asunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
                                  categories: [
                                    "Geography",
                                    "Rajasthan",
                                    "Culture",
                                    "Places",
                                    "Langugage",
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30),

                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Rating & Reviews ⭐",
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
                            height: 100,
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
                                  top: 5,
                                  bottom: 5,
                                  left: 10,
                                  right: 10,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Give your Rating",
                                        style: TextStyle(
                                          fontSize: 24,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      ElevatedButton(
                                        onPressed: () {},
                                        child: Text("Post"),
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

                  ListView.separated(
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 10);
                    },
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return RatingItem();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
