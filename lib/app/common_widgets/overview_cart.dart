import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OverviewCart {

  static overviewCart({required Color color,required String text, String? amount , required bool isSelected})=>
      Container(
        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 18),
        width: 120,
        decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset('assets/images/overview.png',height: 30,width: 30),
            SizedBox(height: 2,),
            Text(text,style: TextStyle(fontSize: 11,color: isSelected ? Colors.white : Colors.black),),
            SizedBox(height: 27,),
            Text(amount ?? "",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16,color: isSelected ? Colors.white : Colors.black),)
          ],
        ),
      );


  static overviewIconCart({required IconData icon, required Color bgColor,required Color textColor,required String text, required bool selected}) =>
      Container(
          alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
        decoration: BoxDecoration(
            color:bgColor,
            borderRadius: BorderRadius.circular(10)

        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 2,vertical: 2),

              decoration: BoxDecoration(
                  color: selected ? Color(0xff5874F2) : Color(0xFFEBEEF0),
                  borderRadius: BorderRadius.circular(4)
              ),
              child:Icon(icon,color: selected ? Colors.white : Colors.black ,size: 12,),),
            SizedBox(width: 8,),
            Text(text,style: TextStyle(color:textColor,fontSize: 10),),
          ],
        ),
      );


  static overviewEntryCart({String? title, String?date})=>

      Container(
        margin: EdgeInsets.only(bottom: 16,),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start ,
              children: [
                Image.asset('assets/images/food.png'),
                SizedBox(width: 6,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title??"Food",style: TextStyle(fontWeight: FontWeight.w600),),
                    Text(date ?? '20 February 2024',style: TextStyle(fontSize: 11,color: Colors.grey),)
                  ],
                )

              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("+\$20+  Vat 0.5%",style: TextStyle(fontWeight: FontWeight.w600),),
                Text('Google play',style: TextStyle(fontSize: 11,color:Colors.grey))

              ],
            )

          ],
        ),
      );


}