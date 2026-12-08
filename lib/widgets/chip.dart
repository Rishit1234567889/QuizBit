import 'package:flutter/material.dart';

Widget CustomChip({required String chipName}) {
  return Container(
                margin: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                padding: EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border:Border.all(color:Colors.indigoAccent, width:4),
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white.withOpacity(0.9),
                ),
                child: Text(
                  chipName,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              );
}