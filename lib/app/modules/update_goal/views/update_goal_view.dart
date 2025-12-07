import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/common_widgets/savings_cart.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/modules/update_goal/view_model/update_goal_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class UpdateGoalView extends GetView<UpdateGoalController>{
  @override
  Widget build(BuildContext context) {
    double total=0;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Goals',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 18),),
        leading: CommonBackButton.backButton(onTap: (){
          print("back");
          Get.back(result:'back');
        }),
      ),
      body: SingleChildScrollView(
        child: Obx(()=>
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
              child: Column(
                children: [

                  controller.totalGoalList.isEmpty ? Container(child: Text("No Goal found"),) : Obx(()=>ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.totalGoalList.length,
                    itemBuilder: (context, index) {
                      var savings = controller.totalGoalList[index];
                      controller.savingsAmt.value = double.tryParse(savings.savingsAmount ??'0') ?? 0;
                      // print("goal id ${savings.goalDetailsID}");
                      print("Saving amountt : ${controller.savingsAmt.value}");
                      return GestureDetector(
                        onTap: (){
                          // print("savings");
                          // openBottomSheet(controller);
                          // var x =  Get.toNamed(Routes.UPDATE_GOAL,arguments: [savings.goalDetailsID]);
                          // if(x == 'back')
                          // {
                          //   controller.fetchGoal();
                          //   controller.monthlyGoal();
                          // }
                        },
                        child: SavingsCart.savingsCart(

                            title:savings.title??'bike',
                            targetAmt: savings.targetAmount??'600',
                            savingAmt: savings.savingsAmount ?? '00'
                        ),
                      );
                    },
                  ),),
                  ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: controller.goalHistoryList.length ,
                  
                      itemBuilder: (cotext,index){
                        var goal = controller.goalHistoryList[index];
                        var dateValue = goal['dateTime'];

                         total += (goal['amount'] is int)
                            ? (goal['amount'] as int).toDouble()
                            : (goal['amount'] ?? 0.0);
                  
                        return DateAmountContainer(
                          date: DateTime.parse(dateValue),
                           amount: (goal['amount'] is int)
                            ? (goal['amount'] as int).toDouble()
                            : (goal['amount'] ?? 0.0),

                        onTap: () {
                  
                            controller.fetchGoalHistory();
                          },
                          backgroundColor: Colors.white,
                          borderColor: Colors.grey.withOpacity(0.3),
                        );
                  
                      }),
                  CommonElevatedButton.btn(onPressed: (){
                    openBottomSheet(controller,total);
                  }, text: 'ADD')
                ],
              ),
            ),
        )
      ),
    );
  }

}




class DateAmountContainer extends StatelessWidget {
  final DateTime date;
  final double amount;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color borderColor;
  final double borderRadius;
  final TextStyle? dateTextStyle;
  final TextStyle? amountTextStyle;

  const DateAmountContainer({
    Key? key,
    required this.date,
    required this.amount,
    this.onTap,
    this.backgroundColor = Colors.white,
    this.borderColor = Colors.transparent,
    this.borderRadius = 12.0,
    this.dateTextStyle,
    this.amountTextStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd MMM yyyy').format(date);
    final formattedAmount = NumberFormat.currency(
      symbol: '৳', // Change symbol (e.g. $, €, etc.)
      decimalDigits: 2,
    ).format(amount);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        margin: EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Date section
            Text(
              formattedDate,
              style: dateTextStyle ??
                  const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
            ),

            // Amount section
            Text(
              formattedAmount,
              style: amountTextStyle ??
                  TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: amount >= 0 ? Colors.green : Colors.red,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}



void openBottomSheet(UpdateGoalController controller, double? total) async {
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
              "Update Your Goals",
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

              updatedGoal[controller.goalId!] = total.toString();
              await  controller.updaateGoalHistory(controller.goalId!,amount,);
               await controller.fetchGoalHistory();
               // controller.totalGoalList.value.fi = '40';
               //  Get.find<SavingsController>().fetchMonthlyGoal();
               //  Get.find<SavingsController>().fetchGoal();
                amount +=  double.tryParse(controller.totalGoalList[0].savingsAmount??'0')??0;
                controller.totalGoalList[0].savingsAmount = amount.toString();
                 controller.savingsAmt.value += amount;
                print('Savings : ${controller.savingsAmt.value}');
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