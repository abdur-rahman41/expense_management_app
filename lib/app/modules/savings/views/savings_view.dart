
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/calendar.dart';
import 'package:expense_management_app/app/common_widgets/savings_cart.dart';
import 'package:expense_management_app/app/modules/add_goal/model/goal_data_model.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/progress_bar/gf_progress_bar.dart';
import 'package:getwidget/getwidget.dart';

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

          child: Column(

            children: [
              SizedBox(height: 20,),
              Text("Current Savings",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600),),
              SizedBox(height: 10,),
              Obx(()=>
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                    decoration: BoxDecoration(
                        color: Color(0xffEBEDF0),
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

                        ),
                        child: Text("৳${controller.totalSalary.value - controller.totalExpense.value}",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w600),),
                      ),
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
                            GestureDetector(
                                onTap:() async {
                                  DateTime? pickedDate =  (await openCalendar())!;
                                  if (pickedDate != null) {

                                    controller.selectedDate.value = pickedDate;
                                    controller.fetchMonthlyGoal();
                                    controller.fetchMonthlyExpense();
                                    controller.fetchMonthlyIncome();


                                  }
                                },
                                child: Icon(Icons.calendar_month_outlined)),
                            SizedBox(width: 8,),
                            Text("${controller.formatMonth(controller.selectedDate.value)} ${controller.formatYear(controller.selectedDate.value)}",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 12),)
                          ],),
                        SizedBox(height: 12,),
                        Text("Goal for this month"),
                        SizedBox(height: 8,),
                        // Container(child: Row(children: [
                        //     Text('\$200'),
                        //   Text('\$500'),
                        // ],),
                        // )
                        // Stack(
                        //   children: [
                        //     Container(
                        //       alignment: Alignment.centerRight,
                        //       padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                        //       // width: 300,
                        //       decoration: BoxDecoration(
                        //           color: Color(0xffF2F3F4),
                        //           borderRadius: BorderRadius.circular(8)
                        //       ),
                        //       child: Text("\$500"),),
                        //     Container(
                        //       padding: EdgeInsets.symmetric(vertical: 4),
                        //       alignment: Alignment.center,
                        //       width: controller.width.value,
                        //       decoration: BoxDecoration(
                        //           color: Color(0xff264DF0),
                        //           borderRadius: BorderRadius.circular(8)
                        //       ),
                        //       child: Text("\$200",style: TextStyle(color: Colors.white),),
                        //     )
                        //   ],)






                        Obx(() {
                          final totalAmount = (controller.monthlyGoalList['totalAmount'] ?? 0).toDouble();
                          final totalSavings = (controller.monthlyGoalList['totalSavingsAmount'] ?? 0).toDouble();

                          // Prevent divide-by-zero or NaN
                          final progress = (totalAmount > 0 && totalSavings.isFinite)
                              ? (totalSavings / totalAmount).clamp(0.0, 1.0)
                              : 0.0;

                          final totalWidth = MediaQuery.of(Get.context!).size.width - 72;
                          final textPosition = (totalWidth * progress).isFinite ? totalWidth * progress : 0.0;

                          return Stack(
                            children: [
                              GFProgressBar(
                                lineHeight: 30,
                                percentage: progress,
                                backgroundColor: const Color(0xffF2F3F4),
                                progressBarColor: const Color(0xff264DF0),
                              ),
                              progress < 0.04 ? Container(): Positioned(
                                left: ((textPosition -10) / 2).isFinite ? (textPosition-10) / 2 : 0,
                                top: 4,
                                child: Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    "\$${totalSavings.toStringAsFixed(0)}",
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 5,
                                top: 4,
                                child: Text(
                                  "\$${totalAmount.toStringAsFixed(0)}",
                                  style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          );
                        }),





                      ],
                    ),),
              ),
        
              SizedBox(height: 24,),

              GestureDetector(
                onTap: (){

                },
                child: Container(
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

                      Obx(()=>
                         controller.totalGoalList.isEmpty ? Container(child: Text("No Goal found"),) : ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: controller.totalGoalList.length,
                            itemBuilder: (context, index) {
                              var savings = controller.totalGoalList[index];
                              print("goal id ${savings.goalDetailsID}");
                              print("Saving amt : ${savings.savingsAmount}");
                              return GestureDetector(
                                // behavior: HitTestBehavior.opaque,
                                onTap: () async {
                                  print("savings");
                                  // openBottomSheet(controller);
                                  RxList<GoalDataModel>goalList=<GoalDataModel>[].obs;
                                  goalList.add(savings);
                                 var x =  await Get.toNamed(Routes.UPDATE_GOAL,arguments: [savings.goalDetailsID,goalList]);
                                  print("Route back $x");
                                 if(x == 'back')
                                   {
                                     print("Route back");
                                     controller.fetchGoal();
                                    await controller.fetchMonthlyGoal();
                                   }
                                },
                                child: SavingsCart.savingsCart(

                                    title:savings.title??'bike',
                                    targetAmt: savings.targetAmount??'600',
                                    savingAmt: savings.savingsAmount??'00',
                                    margin: 10

                                ),
                              );
                            },
                          ),
                      ),



                    ],
                  ),),
              ),
        
            ],
          ),
        ),
      ),
    );
  }

}


void openBottomSheet(SavingsController controller) async {
  TextEditingController et = TextEditingController();
  List<TextEditingController> TEcontrollers = controller.totalGoalList
      .map((goal) => TextEditingController())
      .toList();

  Map<String,String>updatedGoalList={};
  double totalAmount=0;

  await Get.bottomSheet(
    Container(
      height: MediaQuery.of(Get.context!).size.height * 0.50,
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
            

            Obx(() => ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: controller.totalGoalList.length,
              itemBuilder: (context, index) {
                var goal = controller.totalGoalList[index];
                print("Goal id : ${goal.goalDetailsID}");
            
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F7F9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('${index + 1}. ',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Expanded(
                        flex: 2,
                        child: Text(goal.title ?? '',
                            style: const TextStyle(fontSize: 14)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 3,
                        child: TextField(
                            controller: TEcontrollers[index],
                          decoration: const InputDecoration(
                            labelText: "Enter saved amount",
                            border: OutlineInputBorder(),
                            contentPadding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                );
              },
            )),
            
            const SizedBox(height: 20),
            
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff264DF0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
            
                for (int i = 0; i < controller.totalGoalList.length; i++) {
                  // controller.updateSingleGoal(i, controllers[i].text);
                  double currentAmount = double.tryParse(controller.totalGoalList[i].savingsAmount ?? '0') ?? 0;
                  double enteredAmount = double.tryParse(TEcontrollers[i].text) ?? 0;
                  double amount = enteredAmount + currentAmount;
            
                  updatedGoalList[controller.totalGoalList[i].goalDetailsID!]=amount.toString();
                  totalAmount +=  double.tryParse(TEcontrollers[i].text) ?? 0;
                }
                print("amount ${totalAmount}");
                controller.updaateGoalHistory(controller.totalGoalList[0].goalDetailsID!,totalAmount);
                controller.updateGoalDetails(updatedGoalList,totalAmount);
                controller.fetchGoal();
                controller.fetchMonthlyGoal();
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


openCalendar() async {
  DateTime selectedDate = DateTime.now();
  await Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.all(16),
        height: 320,
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Select Date",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ShowCalendar.calendar(
                height: 250,
                currentDate: selectedDate,
                onDateSelected: (date) {
                  selectedDate = date;
                  print("Selected date: $selectedDate");
                  Get.back(); // close dialog after selecting
                },
                weekFormat: false,
              ),
            ),
          ],
        ),
      ),
    ),
  );
  return selectedDate;

}