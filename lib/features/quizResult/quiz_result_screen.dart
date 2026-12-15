import 'package:flutter/material.dart';
import 'package:quizbit/features/quiz/question_model.dart';
import 'package:quizbit/features/quiz/quiz_screen.dart';

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

       bottomNavigationBar: Container(
        child: SizedBox(
          height: 85,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => QuizScreen(
              questionModel: QuestionModel(question: "How many union terroties are there", option1: "9", option2: "10", option3: "7", option4: "6", correctOpt: "7", questionImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZ5Ys2IZn1CPtSfWK9ObAgWYIKCCMiYu4h0i3Jt8N-qA&s=10", queMoney: 20000),
            )));},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 25, 78, 103),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),

            child: Column(
              mainAxisAlignment:MainAxisAlignment.center,
              children: [
                Text(
                  "NEXT",
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
                 Text(
                  "For 180k ",
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
                
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50,),
            Text("Yes, That is Correct",style: TextStyle(fontSize: 26,fontWeight: FontWeight.bold),),
        
            Icon(Icons.check_circle, size: 200, color: Colors.green),
             SizedBox(height: 30,),
            Text("You have selected correct option",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w400),),
         SizedBox(height: 10,),
            Text("Delhi (Option 3 )",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
         SizedBox(height: 35,),
         Padding(
           padding: const EdgeInsets.symmetric(horizontal: 20),
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             Text("Explanation :",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),),
              SizedBox(height: 10,),
              Text(
                "fkldsasj fs jfsdajal fasdl adkls jasldk jfaslkdjaslkd jalsd jflsad jl slkfj sdalkj foirj toire jo gvonrgnrg gdf jgdfk ghsdf hgsdkjfh sjkdf hgkjsdfh gkjsdh gkjsdfh kjdf hgkjsfde hgksjdefh gkjsdf hgkjdfs hgk  a g sd j fkldsasj fs jfsdajal fasdl adkls jasldk jfaslkdjaslkd jalsd jflsad jl slkfj sdalkj foirj toire jo gvonrgnrg gdf jgdfk ghsdf hgsdkjfh sjkdf hgkjsdfh gkjsdh gkjsdfh kjdf hgkjsfde hgksjdefh gkjsdf hgkjdfs hgk  a g sd jfkldsasj ",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w300),
              ),
           ],),
         ),
           
         SizedBox(height: 50,),
            OutlinedButton(onPressed: (){}, child: Text("Ask more about questions"))
          ],
        ),
      ),
    );
  }
}
