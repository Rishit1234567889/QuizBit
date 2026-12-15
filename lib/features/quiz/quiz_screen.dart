import 'package:flutter/material.dart';
import 'package:quizbit/features/leaderboard/leaderboard_screen.dart';
import 'package:quizbit/features/quiz/question_model.dart';
import 'package:quizbit/widgets/option_tile.dart';
import 'package:quizbit/widgets/quiz_drawer.dart';

class QuizScreen extends StatefulWidget {
  QuestionModel questionModel;
  QuizScreen({super.key,required this.questionModel});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    final queModel=widget.questionModel;
    return Scaffold(
      drawer:QuizDrawer(),
      bottomNavigationBar: Container(
        child: SizedBox(
          height: 85,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => LeaderboardScreen()));},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 25, 78, 103),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),

            child: Column(
              mainAxisAlignment:MainAxisAlignment.center,
              children: [
                Text(
                  "Quit",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                Text(
                  "Take 20k only",
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Rs ${queModel.queMoney}",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        // leading: IconButton(icon: Icon(Icons.menu), onPressed: () {}),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 230,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.white,

                    child: Opacity(
                      opacity: 0.70,
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                        child: Image.network(
                          fit: BoxFit.cover,
                          queModel.questionImageUrl,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: -20,
                    right: 0,
                    left: 0,
                    child: Center(
                      child: Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(color: Colors.cyan, width: 4),
                          boxShadow:[
                            BoxShadow(color: Colors.black38,offset: Offset(0,4),blurRadius:8)
                          ]
                        ),
                        child:Center(child:Text("26",style:TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color:Colors.black),)),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 10,
                    left: 20,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:BorderRadius.circular(820),
                         border:Border.all(color:Colors.grey)
                      ),
                      padding:EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                     child:Text("+10 Seconds")
                    ),
                  ),

                  Positioned(
                    bottom: 10,
                    right: 20,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:BorderRadius.circular(820),
                         border:Border.all(color:Colors.grey)
                      ),
                      padding:EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                     child:Text("+30 Seconds")
                    ),
                  ),


                  
                ],
              ),
            ),
            SizedBox(height: 30),


          Column(
            children: [
              Container(
                padding:EdgeInsets.all(14),
                decoration:BoxDecoration( 
                  borderRadius: BorderRadius.circular(12),
                  border:Border.all(color:Colors.blueAccent.shade200)
                ),

                child:Text(queModel.question,
                textAlign:TextAlign.center,
                style:TextStyle(fontSize:20,fontWeight:FontWeight.w600)
                
                ),
              ),
              SizedBox(height: 20,),
            
              optionTile(context:context,optionText: queModel.option1,background:Color.fromARGB(255, 130, 171, 243),borderColor:Colors.cyan,),
              optionTile(context:context,optionText: queModel.option2,background:Color.fromARGB(255, 130, 171, 243),borderColor:Colors.cyan,),
              optionTile(context:context,optionText: queModel.option3,background:Color.fromARGB(255, 6, 139, 112),borderColor:Colors.cyan,showLock:true),
              optionTile(context:context,optionText: queModel.option4,background:Color.fromARGB(255, 130, 171, 243),borderColor:Colors.cyan,),
            ],
          )
          ],
        ),
      ),
    );
  }
}
