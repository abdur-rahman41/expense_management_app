import 'dart:ui';

import 'package:expense_management_app/app/common_widgets/text_view.dart';
import 'package:expense_management_app/app/values/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonElevatedButton {
  static btn(
      {required Function() onPressed,
        required String text,
        Color? btnColor ,Color? textColor}) =>
      GestureDetector(
        onTap: onPressed,
        child: Container(
          width: double.infinity,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: btnColor ?? AppColors.secondaryColor,

            ),
            child: Text(text,style: TextStyle(color: textColor ?? Colors.white,fontWeight: FontWeight.w500),)

        ),
      );


static authButton({required  String text, required String imgUrl})=>
    GestureDetector(

      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.grey, // grey border color
            width: 1,         // border thickness
          ),
        ),
        child: Row(
          children: [
            Image.asset(imgUrl,height: 20,width: 20,),
            SizedBox(width: 24,),
            Text(text,style: TextStyle(fontWeight: FontWeight.w600),)
          ],
        ),
      ),
    );

}