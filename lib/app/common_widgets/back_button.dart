import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonBackButton {
  static backButton({ required VoidCallback onTap})=>
      GestureDetector(
          onTap: onTap,
          child: Container(
            alignment: Alignment.center,
            margin: EdgeInsets.symmetric(horizontal: 12),
            padding: EdgeInsets.only(left: 6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              // borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: Colors.grey
              )
            ),
            child: Icon(Icons.arrow_back_ios,size: 16,),));
}