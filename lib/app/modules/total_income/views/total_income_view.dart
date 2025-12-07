import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/overview_cart.dart';
import 'package:expense_management_app/app/modules/total_income/view_model/total_income_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class TotalIncomeView extends GetView<TotalIncomeController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Total Income',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
        leading: CommonBackButton.backButton(onTap: (){
          Get.back(result: 'back');
        }),
      ),
      body: SingleChildScrollView(
        child: Container(
          alignment: Alignment.center,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 16,),
              Obx(()=>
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
                        child: Text("\$${controller.totalIncome.value}",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w600),),
                      ),
                    ),
                  ),
              ),
              SizedBox(height: 16,),
              Text("Amount that you have earned so far!",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12),),
              // Text("60% of your budget",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12),),
              SizedBox(height: 30),
              Obx(()=>
              controller.totalIncomeList.isEmpty ? Container(child: Center(child: Text("No data found"),)) : ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.only(top: 16,left: 16,right: 16),
                itemCount:controller.totalIncomeList.length,
                itemBuilder: (context, index) {
                  var transactionItem = controller.totalIncomeList[index];

                  return OverviewCart.overviewEntryCart(title: transactionItem.incomeTitle,date: transactionItem.selectedDate,payment: transactionItem.payment,type:'Income' );
                },
              ),
              ),


            ],
          ),
        ),
      ),
    );
  }

}