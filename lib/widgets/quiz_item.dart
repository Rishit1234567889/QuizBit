import 'package:flutter/material.dart';
import 'package:quizbit/models/quiz_model.dart';
import 'package:quizbit/features/quizDetail/quizdetail_screen.dart';

class QuizItem extends StatelessWidget {

  QuizModel quizModel;
  QuizItem({super.key,required this.quizModel});

  @override
  Widget build(BuildContext context) {
    return 
    
    GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>QuizDetailScreen(
          quizModel: QuizModel(
                            title: "Maharo Rajathan",
                            coverImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5tOBvClqGU5NihEbq7NhNLekh4Fyj47Pxxnk7pECbOcj1sDzSWnLtNPMX&s=10",
                          verticalThmbUrl:
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS49qu5W9vTgkVRdnk8v2lIotLmaH3FBwxjm6UuSQrWrJt68iwlSnkkfrAP&s=10",
                         entryFee: 6999,
                          level: 2,
                          playCount: 1234,
                          prizeMoney: 12000,
                           description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incidid sad fsad asd fasd fasd fasd fasd fasf asdf as a cing elit. Sed do eiusmod tempor incidid sad fsad asd fasd fasd fasd fasd fasf asdf as asunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
                            categories: ["Geography","Rajasthan","Culture","Places","Langugage"])
                          
                        ),
        ));
      },
      child: Container(
                        width: 160,
                        height: 250,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(
                              quizModel.coverImageUrl,
                              // ,
                            ),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Colors.black.withOpacity(0.4),
                              ),
                            ),
                            Positioned(
                              top: 12,
                              left: 12,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Entry Fees",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    "Rs.${quizModel.entryFee}",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              top: 12,
                              right: 12,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white.withOpacity(0.9),
                                ),
                                child: Text(
                                  quizModel.level == 3 ?"HARD" :quizModel.level ==2?"MID":quizModel.level ==1?"EASY":"EASY",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
      
                            Positioned(
                              bottom: 32,
                              left: 12,
                              child: Text(
                                quizModel.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
      
                            Positioned(
                              bottom: 12,
                              left: 12,
                              right: 12,
      
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.emoji_events,
                                        size: 16,
                                        color: Colors.white,
                                      ),
                                      Text(
                                        "Rs.${quizModel.prizeMoney}",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.people,
                                        size: 16,
                                        color: Colors.white,
                                      ),
                                      Text(
                                        "${quizModel.playCount}",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
    );
  }
}