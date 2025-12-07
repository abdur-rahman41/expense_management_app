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
            // Image.asset('assets/images/overview.png',height: 30,width: 30),
            Icon(Icons.account_balance_wallet,size: 25,color: isSelected ? Colors.white : Colors.black,),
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
        padding: EdgeInsets.symmetric(horizontal: 14,vertical: 10),
        decoration: BoxDecoration(
            color:bgColor,
            borderRadius: BorderRadius.circular(10)

        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 3,vertical: 3),

              decoration: BoxDecoration(
                  color: selected ? Color(0xff5874F2) : Color(0xFFEBEEF0),
                  borderRadius: BorderRadius.circular(6)
              ),
              child:Icon(icon,color: selected ? Colors.white : Colors.black ,size: 14,),),
            SizedBox(width: 8,),
            Text(text,style: TextStyle(color:textColor,fontSize: 10),),
          ],
        ),
      );


  // static overviewEntryCart({String? title, String?date, String? payment, String? amount, String? type})=>
  //
  //     Container(
  //       margin: EdgeInsets.only(bottom: 16,),
  //       padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
  //
  //       decoration: BoxDecoration(
  //         // color: Color(0xff204AEF).withOpacity(0.2),
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.grey.withOpacity(0.15),
  //             blurRadius: 8,
  //             offset: const Offset(0, 4),
  //           ),
  //         ],
  //         color: Colors.white,
  //         borderRadius: BorderRadius.circular(12),
  //         // border: Border.all(
  //         //   color: Colors.blue
  //         // )
  //       ),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.start ,
  //             children: [
  //               Image.asset('assets/images/food.png'),
  //               SizedBox(width: 6,),
  //               Column(
  //                 mainAxisAlignment: MainAxisAlignment.start,
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   // Text("${title} | ${type}"??"Food",style: TextStyle(fontWeight: FontWeight.w600),),
  //                   Row(
  //                     mainAxisAlignment: MainAxisAlignment.start,
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Text("${title}"??"Food",style: TextStyle(fontWeight: FontWeight.w600),),
  //                       Container(
  //                         alignment: Alignment.center,
  //                         padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
  //                         margin:EdgeInsets.symmetric(horizontal: 8) ,
  //                         decoration: BoxDecoration(
  //                           color: type == 'Income' ? Colors.green.withOpacity(0.4) : Colors.red.withOpacity(0.4),
  //                           borderRadius: BorderRadius.circular(8)
  //                         ),
  //                         child: Text("${type}",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 12)),)
  //
  //
  //                     ],
  //                   ),
  //                   Text(date ?? '20 February 2024',style: TextStyle(fontSize: 11,color: Colors.grey),)
  //                 ],
  //               )
  //
  //             ],
  //           ),
  //           Column(
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             crossAxisAlignment: CrossAxisAlignment.end,
  //             children: [
  //               // Text(amount!= null ? "\$${amount}" : "+\$20+  Vat 0.5%", style: TextStyle(fontWeight: FontWeight.w600),),
  //               Text(payment ?? "Bkash", style: TextStyle(fontSize: 11,color:Colors.grey))
  //
  //             ],
  //           )
  //
  //         ],
  //       ),
  //     );


  // static overviewEntryCart({
  //   String? title,
  //   String? date,
  //   String? payment,
  //   String? amount,
  //   String? type,
  // }) =>
  //     Container(
  //       margin: const EdgeInsets.only(bottom: 16),
  //       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.circular(12),
  //         border: Border.all(
  //           color: const Color(0xff204AEF).withOpacity(0.15), // soft blue border
  //         ),
  //         boxShadow: [
  //           BoxShadow(
  //             color: const Color(0xff204AEF).withOpacity(0.08),
  //             blurRadius: 8,
  //             offset: const Offset(0, 4),
  //           ),
  //         ],
  //       ),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //
  //           Expanded(
  //             child: Row(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Image.asset(
  //                   'assets/images/food.png',
  //                   width: 36,
  //                   height: 36,
  //                 ),
  //                 const SizedBox(width: 10),
  //                 Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     Text(
  //                       "${title}ttttttttt yyyyyy iiii ooooo   yyyyyyyyyyy eeeeeeeee " ?? "Food",
  //                       style:  TextStyle(
  //
  //                         fontWeight: FontWeight.w600,
  //                         fontSize: 14,
  //                         color: Color(0xff1A1D1E),
  //
  //                       ),
  //                       softWrap: false,
  //                       overflow: TextOverflow.ellipsis,
  //                       maxLines: 3,
  //                     ),
  //                     Container(
  //                       alignment: Alignment.center,
  //                       padding: const EdgeInsets.symmetric(
  //                           horizontal: 8, vertical: 2),
  //                       decoration: BoxDecoration(
  //                         color: type == 'Income'
  //                             ? const Color(0xff00C853).withOpacity(0.2) // green tint
  //                             : const Color(0xffD32F2F).withOpacity(0.2), // red tint
  //                         borderRadius: BorderRadius.circular(8),
  //                         border: Border.all(
  //                           color: type == 'Income'
  //                               ? const Color(0xff00C853)
  //                               : const Color(0xffD32F2F),
  //                           width: 0.6,
  //                         ),
  //                       ),
  //                       child: Text(
  //                         type ?? 'Expense',
  //                         style: TextStyle(
  //                           fontWeight: FontWeight.w500,
  //                           fontSize: 11,
  //                           color: type == 'Income'
  //                               ? const Color(0xff00C853)
  //                               : const Color(0xffD32F2F),
  //                         ),
  //                       ),
  //                     ),
  //                     // Row(
  //                     //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                     //   children: [
  //                     //
  //                     //
  //                     //     Container(
  //                     //       alignment: Alignment.center,
  //                     //       padding: const EdgeInsets.symmetric(
  //                     //           horizontal: 8, vertical: 2),
  //                     //       decoration: BoxDecoration(
  //                     //         color: type == 'Income'
  //                     //             ? const Color(0xff00C853).withOpacity(0.2) // green tint
  //                     //             : const Color(0xffD32F2F).withOpacity(0.2), // red tint
  //                     //         borderRadius: BorderRadius.circular(8),
  //                     //         border: Border.all(
  //                     //           color: type == 'Income'
  //                     //               ? const Color(0xff00C853)
  //                     //               : const Color(0xffD32F2F),
  //                     //           width: 0.6,
  //                     //         ),
  //                     //       ),
  //                     //       child: Text(
  //                     //         type ?? 'Expense',
  //                     //         style: TextStyle(
  //                     //           fontWeight: FontWeight.w500,
  //                     //           fontSize: 11,
  //                     //           color: type == 'Income'
  //                     //               ? const Color(0xff00C853)
  //                     //               : const Color(0xffD32F2F),
  //                     //         ),
  //                     //       ),
  //                     //     ),
  //                     //   ],
  //                     // ),
  //                     const SizedBox(height: 4),
  //                     Text(
  //                       date ?? '20 February 2024',
  //                       style: const TextStyle(
  //                         fontSize: 11,
  //                         color: Colors.grey,
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //
  //
  //           Expanded(
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.end,
  //               children: [
  //                 // Text(
  //                 //   amount != null
  //                 //       ? (type == 'Income'
  //                 //       ? "+৳$amount"
  //                 //       : "-৳$amount")
  //                 //       : "+৳120",
  //                 //   style: TextStyle(
  //                 //     fontWeight: FontWeight.w600,
  //                 //     fontSize: 14,
  //                 //     color: type == 'Income'
  //                 //         ? const Color(0xff00C853)
  //                 //         : const Color(0xffD32F2F),
  //                 //   ),
  //                 // ),
  //                 // const SizedBox(height: 4),
  //                 Text(
  //                   payment ?? "Bkash",
  //                   style: const TextStyle(
  //                     fontSize: 11,
  //                     color: Color(0xff6C757D), // muted grey
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //





  static overviewEntryCart({
    String? title,
    String? date,
    String? payment,
    String? amount,
    String? type,
  }) =>
      Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey.shade300,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff204AEF).withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// 👇 Wrap this in Expanded to prevent overflow
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/images/food.png',
                    width: 36,
                    height: 36,
                  ),
                  const SizedBox(width: 10),
                  Expanded( // 👈 this ensures text doesn't overflow
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: Text( title?? "Food",
                        //         style: const TextStyle(
                        //           fontWeight: FontWeight.w600,
                        //           fontSize: 14,
                        //           color: Color(0xff1A1D1E),
                        //         ),
                        //         overflow: TextOverflow.ellipsis,
                        //         maxLines: 3,
                        //       ),
                        //     ),
                        //     Container(
                        //       alignment: Alignment.center,
                        //       padding: const EdgeInsets.symmetric(
                        //           horizontal: 8, vertical: 2),
                        //       decoration: BoxDecoration(
                        //         color: type == 'Income'
                        //             ? const Color(0xff00C853).withOpacity(0.2)
                        //             : const Color(0xffD32F2F).withOpacity(0.2),
                        //         borderRadius: BorderRadius.circular(8),
                        //         border: Border.all(
                        //           color: type == 'Income'
                        //               ? const Color(0xff00C853)
                        //               : const Color(0xffD32F2F),
                        //           width: 0.6,
                        //         ),
                        //       ),
                        //       child: Text(
                        //         type ?? 'Expense',
                        //         style: TextStyle(
                        //           fontWeight: FontWeight.w500,
                        //           fontSize: 11,
                        //           color: type == 'Income'
                        //               ? const Color(0xff00C853)
                        //               : const Color(0xffD32F2F),
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        Text( title?? "Food",
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: Color(0xff1A1D1E),
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 3,
                        ),
                        // SizedBox(height: 2,),
                        Row(children: [
                          Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: type == 'Income'
                                  ? const Color(0xff00C853).withOpacity(0.1)
                                  : const Color(0xffD32F2F).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: type == 'Income'
                                    ? const Color(0xff00C853)
                                    : const Color(0xffD32F2F),
                                width: 0.6,
                              ),
                            ),
                            child: Text(
                              type ?? 'Expense',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 11,
                                color: type == 'Income'
                                    ? const Color(0xff00C853)
                                    : const Color(0xffD32F2F),
                              ),
                            ),
                          ),
                          Expanded(child: Container()),


                        ],),


                        const SizedBox(height: 8),
                        Text(
                          date ?? '20 February 2024',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 16,),

            // ✅ Right-side column
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  payment ?? "Bkash",
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xff6C757D),
                  ),
                ),
              ],
            ),
          ],
        ),
      );


}