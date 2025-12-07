

import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/remainder_carts.dart';

import 'package:expense_management_app/app/modules/remainders/view_model/remainders_controller.dart';


import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class RemaindersView extends GetView<RemaindersController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
          backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text('Remainders',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600),),


        ),
      body: SingleChildScrollView(
        child: Obx(()=>
           controller.remainderList.isEmpty ? Center(child: Container(child: Text("No data found"),),) : Container(
              padding: EdgeInsets.symmetric(horizontal: 18,vertical: 16),
              child: ListView.builder(

                itemCount: controller.remainderList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                 var remainderItem = controller.remainderList[index];

                  return GestureDetector(
                    onTap: (){
                      Get.toNamed(Routes.SET_REMAINDERS);
                    },
                    child:  RemainderCarts.remainderCart(title: remainderItem.selectedBill??'',amount: remainderItem.amount??'', remainderDate: remainderItem.remainderDate??'',dueDate: remainderItem.dueDate ?? ''),);

                },
              ),
            ),
        )
      )
    );
  }

}