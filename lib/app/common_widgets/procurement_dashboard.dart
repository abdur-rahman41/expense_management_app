import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProcurementCard{


  static  procurementDashBoardCard({required String icon ,required String title, required  String amount}) =>

      Container(

         // width: 200,
         // height: 110,
        padding: EdgeInsets.symmetric(horizontal: 14,vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Color(0xffEBEBEB)),

        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff737375)),),
                SvgPicture.asset("assets/images/${icon}",height: 16,width: 16,),

              ],),
            SizedBox(height: 8,),
            Text(amount,style: TextStyle(fontWeight: FontWeight.w700,fontSize: 20),),
            SizedBox(height: 8,),
            Text("Target ৳28145",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff39B200)),),
          ],
        ),

      );


  static purchaseOrderCard()=>
      Container(
        margin: EdgeInsets.only(bottom: 8),
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Color(0xffF2F2F2),

                  )
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(

                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          padding : EdgeInsets.symmetric(vertical:3),
                          child: SvgPicture.asset('assets/images/purchase_order.svg')),
                      SizedBox(width: 8,),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("P.O#20250923105197",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14),),
                                SizedBox(width: 8,),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
                                  decoration: BoxDecoration(
                                      color: Color(0xffFFEFE5),
                                      borderRadius: BorderRadius.circular(200)

                                  ),
                                  child: Text("Pending",style: TextStyle(color: Color(0xffE55800),fontSize: 10,fontWeight: FontWeight.w500),),),


                              ],),
                            SizedBox(height: 4,),
                            Text("Item count: 49",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff737375)),),
                            Text("Total Qty: 280",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff737375)),),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Total Amount: ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff737375)),),
                                Container(child: Text("৳221390",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w700,),))

                              ],
                            ),

                          ],
                        ),
                      ),
                      Container(

                        child: Icon(Icons.more_horiz,color: Color(0xff737375),),)


                    ],
                  )
                ],
              ),),
            Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
                  decoration: BoxDecoration(
                      color: Color(0xffF2F2F2),
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8)
                      )
                  ),
                  child: Text("Mitford",style: TextStyle(color: Color(0xff737375),fontSize: 10,fontWeight: FontWeight.w500),),
                ))

          ],),
      );
}