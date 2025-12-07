
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/overview_cart.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/overview/view_model/overview_controller.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class OverviewView extends GetView<OverviewController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
       backgroundColor: Color(0xffF2F3F4),
      // backgroundColor: Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Overview',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600),),
              controller.user.imgUrl == null ? Container(child: CircularProgressIndicator(),):  Container(
                height: 40,
                  width: 40,
                  child:ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                    child: Image.network(controller.user.imgUrl??''),
                  )),
             // CircleAvatar(child:Image.network(controller.user.imgUrl??''))
            ],
          ),
        )



      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(()=>
                  Container(
                    height: 135,
                    margin: EdgeInsets.only(left: 16,right: 16,top:26,bottom: 28),
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Obx(()=>
                            GestureDetector(
                              onTap :(){
                                controller.selectedTabIndex.value = 0;
                                Get.toNamed(Routes.TOTAL_INCOME,arguments: [controller.totalSalary]);
                              },
                              child: OverviewCart.overviewCart( color :controller.selectedTabIndex.value ==0 ? Color(0xff204AEF) : Colors.white,text: 'Total Income',amount: '৳${controller.totalSalary.value}',isSelected: controller.selectedTabIndex.value == 0 ? true : false),
                            ),
                        ),

                        SizedBox(width: 16,),
                        GestureDetector(
                          onTap: (){
                            controller.selectedTabIndex.value=1;
                            Get.toNamed(Routes.TOTAL_EXPENSES);
                          },
                          child: OverviewCart.overviewCart(color :controller.selectedTabIndex.value ==1 ? Color(0xff204AEF) : Colors.white,text: 'Total Expense',amount: '৳${controller.totalExpense.value}',isSelected: controller.selectedTabIndex.value == 1 ? true : false),
                        ),
        
                        SizedBox(width: 16,),
                        GestureDetector(
                          onTap: (){
                            controller.selectedTabIndex.value=2;
                            Get.toNamed(Routes.TOTAL_BALANCE);
                            // Get.toNamed(Routes.PROCUREMENT);
                          },
                          child:  OverviewCart.overviewCart(color :controller.selectedTabIndex.value ==2 ? Color(0xff204AEF) : Colors.white,text: 'Total Balance',amount: '৳${controller.totalSalary.value-controller.totalExpense.value}',isSelected: controller.selectedTabIndex.value == 2 ? true : false),
                        )
        
                      ],
                    ),
                  ),
              ),

              // SizedBox(height: 12,),
              Container(

                padding: EdgeInsets.symmetric(horizontal: 16,vertical: 4),

                decoration: BoxDecoration(
                  color: Color(0xffFAFAFB),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18),
                  )
                ),
                child: Container(
                   padding: EdgeInsets.symmetric(horizontal: 12,vertical: 28),
                  child: Column(

                    children: [
                      Obx(()=>Container(
                        height: 40,
                        child: ListView(
                            scrollDirection: Axis.horizontal,

                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: (){
                                controller.selectedEntriesIndex.value=0;
                                Get.put(SavingsController());
                                Get.find<HomeController>().tabController.index=1;
                                // Get.toNamed(Routes.SAVINGS);

                              },
                              child: OverviewCart.overviewIconCart(icon: Icons.add,bgColor: controller.selectedEntriesIndex.value == 0 ? Color(0xff204AEF) : Colors.white,textColor: controller.selectedEntriesIndex.value == 0 ? Colors.white : Colors.black,text: 'Savings',selected: controller.selectedEntriesIndex.value == 2 ? true : false),),
                            SizedBox(width: 8,),
                            GestureDetector(
                              onTap: (){
                                controller.selectedEntriesIndex.value=1;
                                Get.find<HomeController>().tabController.index=3;
                                // Get.toNamed(Routes.REMAINDERS);
                              },
                              child: OverviewCart.overviewIconCart(icon : Icons.notifications,bgColor: controller.selectedEntriesIndex.value == 1 ? Color(0xff204AEF) : Colors.white,textColor: controller.selectedEntriesIndex.value == 1 ? Colors.white : Colors.black,text: 'Remind',selected: controller.selectedEntriesIndex.value == 1 ? true : false),),
                            SizedBox(width: 8,),
                            GestureDetector(
                              onTap: (){
                                controller.selectedEntriesIndex.value=2;
                                Get.toNamed(Routes.BUDGET);

                              },
                              child: OverviewCart.overviewIconCart(icon: Icons.account_balance_wallet,bgColor: controller.selectedEntriesIndex.value == 2 ? Color(0xff204AEF) : Colors.white,textColor: controller.selectedEntriesIndex.value == 2 ? Colors.white : Colors.black,text: 'Budget',selected: controller.selectedEntriesIndex.value == 2 ? true : false),),
                            SizedBox(width: 8,),
                            GestureDetector(
                              onTap: (){
                                controller.selectedEntriesIndex.value=3;
                                Get.toNamed(Routes.DEBT);

                              },
                              child: OverviewCart.overviewIconCart(icon: Icons.credit_card_rounded,bgColor: controller.selectedEntriesIndex.value == 3 ? Color(0xff204AEF) : Colors.white,textColor: controller.selectedEntriesIndex.value == 3 ? Colors.white : Colors.black,text: 'Debt',selected: controller.selectedEntriesIndex.value == 3 ? true : false),),
                            SizedBox(width: 8,),
                            GestureDetector(
                              onTap: (){
                                controller.selectedEntriesIndex.value=4;
                                Get.toNamed(Routes.INVESTMENT);

                              },
                              child: OverviewCart.overviewIconCart(icon: Icons.trending_up,bgColor: controller.selectedEntriesIndex.value == 4 ? Color(0xff204AEF) : Colors.white,textColor: controller.selectedEntriesIndex.value == 4 ? Colors.white : Colors.black,text: 'Investment',selected: controller.selectedEntriesIndex.value == 4 ? true : false),),
                            SizedBox(width: 8,),
                            GestureDetector(
                              onTap: (){
                                controller.selectedEntriesIndex.value=5;
                                 Get.toNamed(Routes.DONATION);


                              },
                              child: OverviewCart.overviewIconCart(icon: Icons.redeem,bgColor: controller.selectedEntriesIndex.value == 5 ? Color(0xff204AEF) : Colors.white,textColor: controller.selectedEntriesIndex.value == 5 ? Colors.white : Colors.black,text: 'Donation',selected: controller.selectedEntriesIndex.value == 5 ? true : false),),

                        
                        
                        
                          ],
                        ),
                      ),),

                      SizedBox(height: 16,),
                      Obx(()=>
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    color: controller.selectedEntriesIndex == 0 ?  Color(0xff264DF0) : Color(0xFFEBEEF0),
                                    borderRadius: BorderRadius.circular(6)
                                ),
                                height: 4,width: 16,),
                              SizedBox(width: 8,),
                              Container(
                                decoration: BoxDecoration(
                                    color: controller.selectedEntriesIndex == 1 ?  Color(0xff264DF0) : Color(0xFFEBEEF0),
                                    borderRadius: BorderRadius.circular(6)
                                ),
                                height: 4,width: 16,),
                              SizedBox(width: 8,),
                              Container(
                                decoration: BoxDecoration(
                                    color: controller.selectedEntriesIndex == 2 ?  Color(0xff264DF0) : Color(0xFFEBEEF0),
                                    borderRadius: BorderRadius.circular(6)
                                ),
                                height: 4,width: 16,),
                              SizedBox(width: 8,),
                              Container(
                                decoration: BoxDecoration(
                                    color: controller.selectedEntriesIndex == 3 ?  Color(0xff264DF0) : Color(0xFFEBEEF0),
                                    borderRadius: BorderRadius.circular(6)
                                ),
                                height: 4,width: 16,),
                              SizedBox(width: 8,),
                              Container(
                                decoration: BoxDecoration(
                                    color: controller.selectedEntriesIndex == 4 ?  Color(0xff264DF0) : Color(0xFFEBEEF0),
                                    borderRadius: BorderRadius.circular(6)
                                ),
                                height: 4,width: 16,),
                              SizedBox(width: 8,),
                              Container(
                                decoration: BoxDecoration(
                                    color: controller.selectedEntriesIndex == 5 ?  Color(0xff264DF0) : Color(0xFFEBEEF0),
                                    borderRadius: BorderRadius.circular(6)
                                ),
                                height: 4,width: 16,),


                            ],
                          ),
                      ),

                      SizedBox(height: 22,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(child: Text('Latest Entries',style: TextStyle(fontWeight: FontWeight.w600),),),
                          GestureDetector(
                            onTap: (){
                              Get.toNamed(Routes.ENTRIES);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xffEBEDEF),
                                ),
                                borderRadius: BorderRadius.circular(6)

                              ),
                              child: Icon(Icons.more_horiz_rounded),),
                          )
                        ],
                      ),
                      SizedBox(height: 16,),


                      Obx(()=>
                        controller.transactionList.isEmpty ? Container(child: Center(child: Text("No data found"),)) : ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            padding: EdgeInsets.symmetric(vertical: 14),
                            itemCount:controller.transactionList.length,
                            itemBuilder: (context, index) {
                              var incomeItem = controller.transactionList[index];

                              return OverviewCart.overviewEntryCart(title: incomeItem.title,date: incomeItem.selectedDate,payment: incomeItem.payment,type: incomeItem.type);
                            },
                          ),
                      ),


                    ],
                  ),
                ),
              )
        
        
            ],
          ),
        ),
      ),
    );
  }

}