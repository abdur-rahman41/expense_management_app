import 'package:flutter/material.dart';
//
// class DebtCart{
//
//
//   static debtCart()=>
//       Container(
//
//         padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
//         margin: EdgeInsets.only(bottom: 8),
//         decoration: BoxDecoration(
//             color: Color(0xff2F2F2F),
//             borderRadius: BorderRadius.circular(16)
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text('Parking Violation',style: TextStyle(color: Colors.white,fontSize: 18),),
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 4,vertical: 2),
//
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(4),
//                       color: Colors.red),
//                   child: Row(
//                     children: [
//                       Icon(Icons.local_fire_department_rounded,color: Colors.white,size: 18,),
//                       SizedBox(width: 4,),
//                       Text("22.3.2025",style: TextStyle(color: Colors.white))
//                     ],
//                   ),)
//
//               ],),
//             Text("\$200",style: TextStyle(color: Colors.red,fontSize: 16,fontWeight: FontWeight.w500),),
//             Text('10.3.2025',style: TextStyle(color: Color(0xff727272)),),
//             SizedBox(height: 6,),
//             Container(child: Text('Exceeded  2-hour parking limit ',style: TextStyle(color: Color(0xff727272)),))
//           ],
//
//         ),);
// }




class DebtCardWidget {
  static Widget debtCard({
    required String title,
    required String fineAmount,
    required String violationDate,
    required String issueDate,
    required String reason,
    required bool isPaid,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      // margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        // gradient: const LinearGradient(
        //   colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
        //   begin: Alignment.topLeft,
        //   end: Alignment.bottomRight,
        // ),
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(

                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xff264DF0),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.local_fire_department_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      issueDate,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),


          Text(
            fineAmount,
            style: TextStyle(
              color: isPaid == true ? Colors.green : Colors.red,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),

          // 🔹 Violation Date
          Text(
            violationDate,
            style: TextStyle(
              color: Colors.black.withOpacity(0.5),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 8),


          Text(
            reason,
            style:  TextStyle(
              color: Colors.black.withOpacity(0.5),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
