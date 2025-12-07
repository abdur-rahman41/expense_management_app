import 'package:flutter/material.dart';

class SettingsCart{
  static settingsCart({required Widget icon, required String title,Color? color})=>
      Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                icon,
                const SizedBox(width: 12,),
                Text(title,style: TextStyle(color:color,fontWeight: FontWeight.w500,fontSize: 14),),


                Expanded(child: Container(
                  alignment: Alignment.centerRight,
                  child: Icon(Icons.arrow_forward_ios_rounded,size: 18,),))

              ],
            ),
            Divider(thickness: 1,height: 25,)
          ],
        ),
      );
}