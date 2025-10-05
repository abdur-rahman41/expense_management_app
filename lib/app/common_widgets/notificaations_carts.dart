import 'package:flutter/material.dart';

class NotificationsCarts{

  static notificationCart()=>
      Container(
        margin: EdgeInsets.only(bottom: 16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset('assets/images/burger.png',height: 40,width: 40,),
                        SizedBox(width: 6,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Food",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w600),),
                            Text("You just paid for bill",style: TextStyle(fontSize: 10,color: Color(0xFFABAFB4)),)

                          ],
                        )
                      ],
                    ),


                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    Text("Just now",style: TextStyle(fontSize: 10,color:Color(0xFFABAFB4))),
                    SizedBox(height: 4,),
                    Icon(Icons.more_horiz,size: 18,color: Colors.grey,),

                  ],
                ),

              ],
            ),
            SizedBox(height: 16,),
            Divider(height: 2,)
          ],
        ),
      );


}