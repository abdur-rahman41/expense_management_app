import 'package:arc_progress_bar_new/arc_progress_bar_new.dart';
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/calendar.dart';
import 'package:expense_management_app/app/common_widgets/debt_cart.dart';
import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/modules/debt_details/view_model/debt_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/progress_bar/gf_progress_bar.dart';
import 'package:getwidget/getwidget.dart';
import 'package:intl/intl.dart';


class DebtDetailsView extends GetView<DebtDetailsController>{
  @override
  Widget build(BuildContext context) {


    // TODO: implement build
   return Scaffold(
       backgroundColor: Color(0xffF2F3F4),
     appBar: AppBar(
       backgroundColor: Colors.white,
       title: Text('Debt Details',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
       leading: CommonBackButton.backButton(onTap: (){
          Get.back(result: 'back');
       }),
     ),
     body: SingleChildScrollView(
       child: Container(
         padding: EdgeInsets.symmetric(horizontal: 16,vertical: 24),
         child: Column(
           children: [
             // Container(
             //   child: Row(
             //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
             //     children: [
             //       Icon(Icons.arrow_back_ios_new),
             //       Text("${controller.formatMonth(controller.currentDate)} ${controller.formatYear(controller.currentDate)}",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 12),),
             //       Icon(Icons.arrow_forward_ios)
             //
             //   ],)
             //   ,),
             DebtCardWidget.debtCard(
               isPaid: controller.isPaid,
               title: controller.debtModel.debtTitle??'',
               fineAmount: '\$${controller.debtModel.amount}',
               violationDate: controller.debtModel.dueDate??'',
               issueDate: controller.debtModel.debtDate ?? '22.3.2025',
               reason: controller.debtModel.description ?? 'Exceeded 2-hour parking limit',
             ),
            Obx((){
              double paidAmount = double.tryParse(controller.latestDebtHistoryBYDate['amount']?.toString() ?? '0') ?? 0.0;
              double totalAmount = double.tryParse(controller.debtModel.amount??'')??0 ;
              int percentage = totalAmount > 0
                  ? ((paidAmount * 100) / totalAmount).round()
                  : 0;
              double progress = (paidAmount*100.0)/(totalAmount);
              return  Container(

                decoration: BoxDecoration(
                  // color: Colors.white
                ),
                child: ArcProgressBar(
                  percentage: progress,
                  arcThickness: 16,
                  innerPadding: 60,
                  animateFromLastPercent: true,
                  handleSize: 4,
                  backgroundColor: Colors.grey,
                  foregroundColor: const Color(0xff264DF0),
                  centerWidget: Container(
                      padding: EdgeInsets.only(top: 100),
                      child: Text("${percentage}%",style: TextStyle(fontSize: 24,fontWeight: FontWeight.w600),)),
                ),
              );
            }),
             Container(
               padding: EdgeInsets.symmetric(horizontal: 140,vertical: 8),
               decoration: BoxDecoration(
                 color:  const Color(0xff264DF0),
                 borderRadius: BorderRadius.circular(14)
               ),
               child: Column(
                 children: [
                   Text('Total',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,fontSize: 12),),
                   Text('\$${controller.debtModel.amount}',style: TextStyle(color: Colors.white,fontSize: 14),)
                 ],
               ),
             ),
             SizedBox(height: 16,),
             Row(children: [
               Expanded(
                 child: Obx(()=>GestureDetector(
                   onTap: (){
                     controller.selectedButton.value=0;
                     openBottomSheet(controller,0);
                   },
                   child: Container(
                     padding: EdgeInsets.symmetric(vertical: 4),
                     decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(16),
                         color: controller.selectedButton ==0 ? Color(0xff264DF0) : Colors.white
       
                     ),
                     child: Column(
                       children: [
                         Text('Paid',style: TextStyle(color: controller.selectedButton.value == 0 ? Colors.white : Colors.black,fontSize: 10),),
                         Text('\$${controller.latestDebtHistoryBYDate['amount']??0.0}',style: TextStyle(color: controller.selectedButton.value == 0 ? Colors.white : Colors.black),)
                       ],
                     ),),
                 ),)
               ),
               SizedBox(width: 8,),
               Expanded(
                 child: Obx((){
       
                   double totalAmount = double.tryParse(controller.debtModel.amount?.toString() ?? '0') ?? 0.0;
                   double paidAmount = double.tryParse(controller.latestDebtHistoryBYDate['amount']?.toString() ?? '0') ?? 0.0;
       
                   double unpaidAmount = totalAmount - paidAmount;
                   return GestureDetector(
                     onTap: (){
                       controller.selectedButton.value=1;
                     },
                     child: Container(
                       padding: EdgeInsets.symmetric(vertical: 4),
                       decoration: BoxDecoration(
                           borderRadius: BorderRadius.circular(16),
                           color: controller.selectedButton.value == 1 ? Color(0xff264DF0) : Colors.white
       
                       ),
                       child: Column(
                         children: [
                           Text('Unpaid',style: TextStyle(color: controller.selectedButton.value == 1 ? Colors.white : Colors.black,fontSize: 10),),
                           Text("\$$unpaidAmount"??'',style: TextStyle(color: controller.selectedButton.value == 1 ? Colors.white : Colors.black),)
                         ],
                       ),),
                   );
                 })
               )
             ],),
             Obx(()=>Container(
               height: 430,
               padding: EdgeInsets.symmetric(horizontal: 4,vertical: 32),
               child: ShowCalendar.calendar(
       
                 // height: 240,
                   weekFormat: false,
                   selectedDate: controller.selectedDate.value,
                   currentDate: controller.currentDate, onDateSelected: (date){
       
                 controller.selectedDate.value = date;
                 controller.fetchLatestDebtHistoryByDate(date);
               }),)),
       
       
       
       
           ],
         ),
       ),
     ),
   );
  }

}




void openBottomSheet(DebtDetailsController controller, double? total) async {
  TextEditingController amountController = TextEditingController();


  Map<String,String>updatedGoal={};
  double totalAmount=0;

  await Get.bottomSheet(
    Container(
      height: MediaQuery.of(Get.context!).size.height * 0.30,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Text(
              "Update Your Payments",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Scrollable list of goals
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(10),
              ),
              child:TextField(
                controller: amountController,
                decoration: const InputDecoration(
                  labelText: "Enter saved amount",
                  border: OutlineInputBorder(),
                  contentPadding:
                  EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                ),
                keyboardType: TextInputType.number,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff264DF0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () async {

                double amount = double.tryParse(amountController.text.trim()) ?? 0.0;
                print("Debt amount");
                print(controller.latestDebtHistory['amount']);
                amount+= controller.latestDebtHistory['amount'] == null ? 0 :  controller.latestDebtHistory['amount'];
                double totalDebtAmount = double.tryParse(controller.debtModel.amount??'')??0 ;
                controller.updateDebtHistory(amount);
                controller.fetchLatestDebtHistory();
                controller.fetchLatestDebtHistoryByDate(controller.currentDate);



                Get.back();
              },
              child: const Text(
                "Save Changes",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}