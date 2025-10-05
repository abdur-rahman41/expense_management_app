import 'package:flutter/material.dart';

class SavingsCart{

  static savingsCart({required  double height })=>
      Container(
        margin: EdgeInsets.only(bottom: 24),
        child: Row(
        children: [
          Image.asset('assets/images/bike.png',height: 35,width: 35,),
          Container(
            padding: EdgeInsets.only(left: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('New Bike',style: TextStyle(fontSize: 11,fontWeight: FontWeight.w600),),
                SizedBox(height: 4,),
                Container(

                  child: Stack(
                    children: [
                      Container(
                        alignment: Alignment.centerRight,
                        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 1.5),
                        width: 300,
                        decoration: BoxDecoration(
                          color: Color(0xFFDFE0E2),
                        ),


                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 40,vertical: 1.5),
                        alignment: Alignment.centerLeft,
                        width: height,
                        decoration: BoxDecoration(
                          color: Color(0xff264DF0),

                        ),
                      )
                    ],),),
                SizedBox(height: 4,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("\$300",style: TextStyle(color: Color(0xFFACB1B6),fontSize: 12),),
                    SizedBox(width: 237,),
                    Text("\$600",style: TextStyle(color: Color(0xFFACB1B6),fontSize: 12),),

                  ],
                )
              ],
            ),
          )
        ],
      ),);
}