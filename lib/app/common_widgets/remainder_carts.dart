import 'package:flutter/material.dart';

class RemainderCarts{

  static remainderCart({ required String title,required String amount, required String remainderDate,required String dueDate})=>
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
                    Text('Remainder date : ${remainderDate}',style: TextStyle(fontSize: 12),),
                    SizedBox(height: 3,),
                    Text("${title}",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),),
                    Text("\$${amount}",style: TextStyle(fontSize: 12),)
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Icon(Icons.more_horiz,size: 18,color: Colors.grey,),
                    Text("Due on",style: TextStyle(fontSize: 10,)),
                    Text("${dueDate}",style: TextStyle(fontSize: 10))
                  ],
                ),

              ],
            ),
            SizedBox(height: 12,),
            Divider(height: 2,)
          ],
        ),
      );


}