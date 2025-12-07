// import 'package:flutter/material.dart';
//
// class SavingsCart{
//
//
//
//   static savingsCart({required  double width , required  String title , required String targetAmt, required String savingAmt})=>
//       Container(
//         margin: EdgeInsets.only(bottom: 24),
//         child: Row(
//         children: [
//           Image.asset('assets/images/bike.png',height: 35,width: 35,),
//           Container(
//             padding: EdgeInsets.only(left: 10),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,style: TextStyle(fontSize: 11,fontWeight: FontWeight.w600),),
//                 SizedBox(height: 4,),
//                 Container(
//
//                   // child: Stack(
//                   //   children: [
//                   //     Container(
//                   //       alignment: Alignment.centerRight,
//                   //       padding: EdgeInsets.symmetric(horizontal: 8,vertical: 1.5),
//                   //       width: 300,
//                   //       decoration: BoxDecoration(
//                   //         color: Color(0xFFDFE0E2),
//                   //       ),
//                   //
//                   //
//                   //     ),
//                   //     Container(
//                   //       padding: EdgeInsets.symmetric(horizontal: 40,vertical: 1.5),
//                   //       alignment: Alignment.centerLeft,
//                   //       // width: width,
//                   //       decoration: BoxDecoration(
//                   //         color: Color(0xff264DF0),
//                   //
//                   //       ),
//                   //     )
//                   //   ],),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                             Expanded(
//                               child: Container(
//                                 // padding: EdgeInsets.symmetric(horizontal: 40,vertical: 1.5),
//                                 alignment: Alignment.centerLeft,
//                                  // width: 100,
//                                 decoration: BoxDecoration(
//                                   color: Color(0xff264DF0),
//
//                                 ),
//                               ),
//                             ),
//                             Expanded(
//                           child: Container(
//                             padding: EdgeInsets.symmetric(vertical: 1.5),
//                             // width: 300,
//                               decoration: BoxDecoration(
//                               color: Color(0xFFDFE0E2),
//                             ),
//
//                           ),
//                         )
//
//                       ],
//                   ),
//
//                 ),
//                 SizedBox(height: 4,),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("\$${savingAmt}",style: TextStyle(color: Color(0xFFACB1B6),fontSize: 12),),
//                     SizedBox(width: 237,),
//                     Text("\$${targetAmt}",style: TextStyle(color: Color(0xFFACB1B6),fontSize: 12),),
//
//                   ],
//                 )
//               ],
//             ),
//           )
//         ],
//       ),);
//
//
// }


import 'package:flutter/material.dart';

class SavingsCart {
  static Widget savingsCart({

    required String title,
    required String targetAmt,
    required String savingAmt,
      double? margin
  }) {

    final double target = double.tryParse(targetAmt) ?? 0;
    final double saved = double.tryParse(savingAmt) ?? 0;


    final double progress = target > 0 ? (saved / target).clamp(0.0, 1.0) : 0.0;

    return Container(
      margin:  EdgeInsets.only(bottom:margin??0),
      color: Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/images/bike.png', height: 35, width: 35),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),


                Container(
                  padding: EdgeInsets.only(right: 16),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: const Color(0xFFDFE0E2),
                     valueColor: const AlwaysStoppedAnimation(Color(0xff264DF0)),

                  ),
                ),

                const SizedBox(height: 4),
                Container(
                  padding: EdgeInsets.only(right: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$$savingAmt",
                        style: const TextStyle(color: Color(0xFFACB1B6), fontSize: 12),
                      ),
                      Text(
                        "\$$targetAmt",
                        style: const TextStyle(color: Color(0xFFACB1B6), fontSize: 12),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
