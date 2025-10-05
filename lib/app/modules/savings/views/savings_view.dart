
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/savings_cart.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class SavingsView extends GetView<SavingsController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0xffF2F3F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Savings ',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),

      ),
      body: SingleChildScrollView(
        child: Container(
            // padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20,),
              Text("Current Savings",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600),),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                decoration: BoxDecoration(
                    color: Color(0xffEBEDF0),
                    // borderRadius: BorderRadius.circular(12)
                    shape: BoxShape.circle
        
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      color: Color(0xffE5E7EA),
                      shape: BoxShape.circle
        
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 35,vertical: 35),
                    decoration: BoxDecoration(
                      color: Color(0xff2850F1),
                      shape: BoxShape.circle,
                      // borderRadius: BorderRadius.circular(34)
                    ),
                    child: Text("\$800",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w600),),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Obx(()=>
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
        
                    padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.calendar_month_outlined),
                            SizedBox(width: 8,),
                            Text("July 2024",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 12),)
                          ],),
                        SizedBox(height: 12,),
                        Text("Goal for this month"),
                        SizedBox(height: 8,),
                        // Container(child: Row(children: [
                        //     Text('\$200'),
                        //   Text('\$500'),
                        // ],),
                        // )
                        Stack(
                          children: [
                            Container(
                              alignment: Alignment.centerRight,
                              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                              width: 300,
                              decoration: BoxDecoration(
                                  color: Color(0xffF2F3F4),
                                  borderRadius: BorderRadius.circular(8)
                              ),
                              child: Text("\$500"),),
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 4),
                              alignment: Alignment.center,
                              width: controller.width.value,
                              decoration: BoxDecoration(
                                  color: Color(0xff264DF0),
                                  borderRadius: BorderRadius.circular(8)
                              ),
                              child: Text("\$200",style: TextStyle(color: Colors.white),),
                            )
                          ],)
        
                      ],
                    ),)
              ),
        
        
        
              SizedBox(height: 24,),
        
        
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16)
              ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8,vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(child: Text('Your Goals',style: TextStyle(fontWeight: FontWeight.w600),),),
                        GestureDetector(
                          onTap: (){
                             Get.toNamed(Routes.YOUR_GOAL);
              
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 4,vertical: 2),
                            decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xffEBEDEF),
                                ),
                                borderRadius: BorderRadius.circular(8)
              
                            ),
                            child: Icon(Icons.more_horiz_rounded),),
                        )
                      ],
                    ),
                  ),

                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 30,
                    itemBuilder: (context, index) {
                      return Obx(() => SavingsCart.savingsCart(
                        height: controller.width.value,
                      ));
                    },
                  ),
              
                ],
              ),),
        
        
        
        
        
            ],
          ),
        ),
      ),
    );
  }

}