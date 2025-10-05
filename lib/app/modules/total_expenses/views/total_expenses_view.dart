
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/calendar.dart';
import 'package:expense_management_app/app/common_widgets/overview_cart.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/modules/total_expenses/view_model/total_expenses_controller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_calendar_carousel/flutter_calendar_carousel.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'dart:math' as math;

class TotalExpensesView extends GetView<TotalExpensesController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return DefaultTabController(length: 2, child: Scaffold(
      backgroundColor: Color(0xffF2F3F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Total Expenses ',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
        leading: CommonBackButton.backButton(onTap: (){Get.back();}
        ),
      ),


      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
        
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14,),
                child: ShowCalendar.calendar(
                  height: 140,
                  currentDate: controller.currentDate, onDateSelected: (date){
                controller.selectedDate = date;
              }),),
        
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
                    child: Text("\$16000",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w600),),
                  ),
                ),
              ),
              SizedBox(height: 16,),
              Text("You  have spend total",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12),),
              Text("60% of your budget",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12),),
              SizedBox(height: 30),
        
              Container(

                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topRight:Radius.circular(20),topLeft: Radius.circular(20) )
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [


                    //
                    // TabBar(
                    //   tabs: [
                    //     Tab( text: "Spends"),
                    //     Tab( text: "Categories"),
                    //
                    //   ],
                    //   indicatorColor:  Color(0xff2850F1),
                    //   indicatorSize: TabBarIndicatorSize.tab,
                    //   indicatorWeight: 4,
                    //   indicatorPadding: EdgeInsets.symmetric(horizontal: 20),
                    // ),
                    // Container(
                    //   height: 400,
                    //   child: TabBarView(
                    //       children: [
                    //
                    //         ListView.builder(
                    //           padding: EdgeInsets.only(top: 16,left: 16,right: 16),
                    //           itemCount: 10,
                    //           physics: NeverScrollableScrollPhysics(),
                    //           shrinkWrap: true,
                    //           itemBuilder: (context, index) {
                    //             return OverviewCart.overviewEntryCart();
                    //           },
                    //         ),
                    //
                    //         Container(
                    //           height: 300,
                    //           child: Column(
                    //             children: [
                    //
                    //
                    //                 Stack(
                    //                   children: [
                    //                     Container(
                    //                       margin: EdgeInsets.symmetric(horizontal: 24,vertical: 12),
                    //
                    //                        height:200,
                    //                       decoration: BoxDecoration(
                    //                           color: Color(0xFFF5F6F7),
                    //                         borderRadius: BorderRadius.circular(16)
                    //
                    //                       ),
                    //                       child: PieChart(
                    //
                    //                         PieChartData(
                    //                           startDegreeOffset: 180,
                    //                           sectionsSpace: 0.2,
                    //                           centerSpaceRadius: 70.0,
                    //
                    //                           sections: [
                    //                             PieChartSectionData(
                    //                               value: 10,
                    //                               color: Color(0xFF224BF0),
                    //                               showTitle: true,
                    //                               radius: 25,
                    //                               title: '60%'
                    //
                    //
                    //                             ),
                    //                             PieChartSectionData(
                    //                               value: 6,
                    //                               color: Color(0xFF68A4EC),
                    //                               showTitle: true,
                    //                               radius: 20,
                    //                                 title: '10%'
                    //                             ),
                    //                             PieChartSectionData(
                    //                               value: 14,
                    //                               color: Color(0xFFA9CBF4),
                    //                                showTitle: true,
                    //                               radius: 22,
                    //                               title: '30%'
                    //                             ),
                    //                             PieChartSectionData(
                    //                               value: 30,
                    //                               color: Colors.transparent,
                    //                               showTitle: false,
                    //                               radius: 42,
                    //                             ),
                    //                           ],
                    //                         ),
                    //                       ),
                    //                     ),
                    //                     Positioned(
                    //                       top: 140,
                    //                       left: 140,
                    //                       child: Row(
                    //                         mainAxisAlignment: MainAxisAlignment.center,
                    //                         children: const [
                    //                           _LegendItem(color: Color(0xFF224BF0), text: "Food"),
                    //                           SizedBox(width: 20),
                    //                           _LegendItem(color: Color(0xFF68A4EC), text: "Rent"),
                    //                         ],
                    //                       ),
                    //                     ),
                    //                     Positioned(
                    //                         top: 160,
                    //                         left: 140,
                    //                         child: _LegendItem(color: Color(0xFFADD8E6), text: "Shopping")),
                    //                     Positioned(
                    //                         top: 90,
                    //                         left: 190,
                    //                         child:  Container(
                    //                           padding: EdgeInsets.all(3),
                    //                             decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    //
                    //                             child: Container(width: 16, height: 16, decoration: BoxDecoration(color: Color(0xFFDCDFE2), shape: BoxShape.circle)))),
                    //
                    //                   ],
                    //                 ),
                    //               SizedBox(height: 4,),
                    //
                    //               Container(
                    //                 child: ListView.builder(
                    //                   padding: EdgeInsets.only(top: 16,left: 16,right: 16),
                    //                   itemCount: 3,
                    //                   physics: NeverScrollableScrollPhysics(),
                    //                   shrinkWrap: true,
                    //                   itemBuilder: (context, index) {
                    //                     return OverviewCart.overviewEntryCart();
                    //                   },
                    //                 ),
                    //               ),
                    //
                    //           ],
                    //         ),),
                    //
                    //
                    //       ]),
                    // )
                    //





                    Container(
                      padding: EdgeInsets.only(top: 24,left: 22,right: 22),
                      child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Obx(()=>GestureDetector(
                                onTap: (){
                                  controller.selectedTab.value=0;
                                },
                                child: Container(
                                  child: Column(
                                    children: [
                                      Text("Spends",style: TextStyle(color: controller.selectedTab.value == 0 ? Colors.black : Color(0xFF9CA1A7),fontWeight: FontWeight.w600),),
                                      SizedBox(height: 8,),
                                      Container(
                                        height:  controller.selectedTab.value == 0 ? 3 :1,

                                        color: controller.selectedTab.value == 0 ? Color(0xff2850F1) : Colors.grey,
                                      )

                                    ],
                                  ),
                                ),
                              ),),
                            ),

                            Expanded(
                              child: Obx(()=>GestureDetector(
                                onTap: (){
                                  controller.selectedTab.value=1;
                                },
                                child: Container(
                                  child: Column(
                                    children: [
                                      Text("Categories",style: TextStyle(color: controller.selectedTab.value == 1 ? Colors.black : Color(0xFF9CA1A7),fontWeight: FontWeight.w600)),
                                      SizedBox(height: 8,),
                                      Container(
                                        height:  controller.selectedTab.value == 1 ? 3 :1,

                                        color: controller.selectedTab.value == 1 ? Color(0xff2850F1) : Colors.grey,
                                      )
                                    ],
                                  ),
                                ),
                              )),
                            ),
                        ],),


                      ],
                      ),
                    ),
                    SizedBox(height: 12,),

                    Obx(()=>
                        Container(
                          // height: 300,
                          child: Column(
                            children: [


                              controller.selectedTab.value == 1 ?
                              Container(
                                child: Stack(
                                  children: [
                                    Container(
                                      margin: EdgeInsets.symmetric(horizontal: 24,vertical: 12),
                                      padding: EdgeInsets.only(top:30),

                                      height:200,
                                      decoration: BoxDecoration(
                                          color: Color(0xFFF5F6F7),
                                          borderRadius: BorderRadius.circular(16)

                                      ),
                                      child: PieChart(

                                        PieChartData(
                                          startDegreeOffset: 180,
                                          sectionsSpace: 0.2,
                                          centerSpaceRadius: 70.0,

                                          sections: [
                                            PieChartSectionData(
                                                value: 10,
                                                color: Color(0xFF224BF0),
                                                showTitle: true,
                                                radius: 25,
                                                title: '60%'


                                            ),
                                            PieChartSectionData(
                                                value: 6,
                                                color: Color(0xFF68A4EC),
                                                showTitle: true,
                                                radius: 20,
                                                title: '10%'
                                            ),
                                            PieChartSectionData(
                                                value: 14,
                                                color: Color(0xFFA9CBF4),
                                                showTitle: true,
                                                radius: 22,
                                                title: '30%'
                                            ),
                                            PieChartSectionData(
                                              value: 30,
                                              color: Colors.transparent,
                                              showTitle: false,
                                              radius: 42,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 150,
                                      left: 140,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: const [
                                          _LegendItem(color: Color(0xFF224BF0), text: "Food"),
                                          SizedBox(width: 20),
                                          _LegendItem(color: Color(0xFF68A4EC), text: "Rent"),
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                        top: 170,
                                        left: 140,
                                        child: _LegendItem(color: Color(0xFFADD8E6), text: "Shopping")),
                                    Positioned(
                                        top: 110,
                                        left: 180,
                                        child:  Container(
                                            padding: EdgeInsets.all(3),
                                            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),

                                            child: Container(width: 16, height: 16, decoration: BoxDecoration(color: Color(0xFFDCDFE2), shape: BoxShape.circle)))),

                                  ],
                                ),
                              ) : Container(),

                              SizedBox(height: 4,),

                              Container(
                                child: ListView.builder(
                                  padding: EdgeInsets.only(top: 16,left: 16,right: 16),
                                  itemCount: 10,
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    return OverviewCart.overviewEntryCart();
                                  },
                                ),
                              ),

                            ],
                          ),
                        ),
                    ),






                  ],
                ),
              )
            ],
        
          ),
        ),
      ),


    ));
  }

}






class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}