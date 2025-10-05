import 'package:flutter/material.dart';

class RemainderCarts{

  static remainderCart()=>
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
                    Text('Remainder date : 26 may 2024',style: TextStyle(fontSize: 10),),
                    SizedBox(height: 4,),
                    Text("Bill payment",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w600),),
                    Text("\$200",style: TextStyle(fontSize: 10),)
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Icon(Icons.more_horiz,size: 18,color: Colors.grey,),
                    Text("Due on",style: TextStyle(fontSize: 10,)),
                    Text("3 Aug 2024",style: TextStyle(fontSize: 10))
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