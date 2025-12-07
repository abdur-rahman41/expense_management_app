import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/overview_cart.dart';
import 'package:expense_management_app/app/modules/Budget/view_model/budget_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BudgetView extends GetView<BudgetController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Budget',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
        leading: CommonBackButton.backButton(onTap: (){
          Get.back(result: 'back');
        }),
      ),
      body:Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Obx(()=>
            controller.budgetList.isEmpty ? Container(child: Center(child: Text("No data found"),)) : ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(vertical: 14),
              itemCount:controller.budgetList.length,
              itemBuilder: (context, index) {
                var budgetItem = controller.budgetList[index];

                return OverviewCart.overviewEntryCart(title: budgetItem.budgetCategory,payment: budgetItem.payment,date: formatDate(budgetItem.createdAt??controller.now),amount: budgetItem.amount,type: 'Budget');
              },
            ),
            ),
          ],
        ),

      ),
    );
  }
  
}

String formatDate(DateTime date) {

  return DateFormat('dd MMMM yyyy').format(date);
}