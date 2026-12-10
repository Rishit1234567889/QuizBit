import 'package:flutter/material.dart';

Widget prizeTile({
  required String price,
  bool active=false
}){
  return Container(
    width: double.infinity,
    margin: EdgeInsets.symmetric(vertical: 3,horizontal: 20),
    padding: EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.deepOrange),
      borderRadius: BorderRadius.circular(40),
      color: active? Colors.deepPurpleAccent: Colors.deepOrangeAccent.shade100
    ),
    child: Center(child: Text(price,style: TextStyle(fontSize: 15,fontWeight: FontWeight.w700,color: Colors.white),)),
  );
}