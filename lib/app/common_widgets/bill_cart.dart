import 'package:flutter/material.dart';

class BillCart{
  static billCart({required String title})=>
      Container(
        margin: EdgeInsets.only(bottom: 8),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title),
                Icon(Icons.delete_forever)



              ],
            ),
            Divider(height: 14,)
          ],
        ),
      );
}