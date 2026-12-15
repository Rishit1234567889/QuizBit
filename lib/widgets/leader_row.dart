import 'package:flutter/material.dart';

Widget leaderRow ({
  required String imageUrl,
  required String rank,
  required String name,
  required String amount,
  required String  title,
  bool isHighlighted = false

}){
  return  Container(
                padding: EdgeInsets.symmetric(vertical: 12,horizontal: 8),
                decoration: BoxDecoration(color: isHighlighted? Colors.green.shade100: Colors.transparent,borderRadius: BorderRadius.circular(10)),
                child: Row(
                  children: [
                    SizedBox(width:40, child: Text(rank,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18))),
                    CircleAvatar(radius: 15,backgroundImage: NetworkImage(imageUrl),),
                    SizedBox(width: 15,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name),
                        Text(amount,style: TextStyle(fontSize: 12))
                      ],
                    ),
                    Spacer(),
                    Text(title,style: TextStyle(fontWeight: FontWeight.bold,fontStyle: FontStyle.italic)),
                    SizedBox(width: 20,)
                  ],
                ),
              );
}