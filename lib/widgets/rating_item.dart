import 'package:flutter/material.dart';

Widget RatingItem(){
  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: List.generate(
                                5,
                                (index) => Icon(
                                  Icons.star,
                                  color: index < 4
                                      ? Colors.amberAccent
                                      : Colors.grey,
                                ),
                              ),
                            ),
                            Text("Posted 3 days ago"),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 15,
                              backgroundImage: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaEaEtr0SP0t3EniKRBfE9p0wrdOA86xrdo9Cp4xcshQ&s=10",
                              ),
                            ),
                            SizedBox(width: 5),
                            Text("John Nolan", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
                          ],
                        ),

                        SizedBox(height: 10),
                        Text(
                          "This quiz was really fun and challenging! I learned a lot about Rajasthan's culture and geography. Highly recommend it to anyone interested in Indian history. The questions were well-crafted and the interface was user-friendly. Looking forward to more quizzes from this platform!",
                        ),
                      ],
                    ),
                  );
}