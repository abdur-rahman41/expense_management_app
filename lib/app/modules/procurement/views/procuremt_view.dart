import 'package:expense_management_app/app/common_widgets/calendar.dart';
import 'package:expense_management_app/app/common_widgets/procurement_dashboard.dart';
import 'package:expense_management_app/app/modules/procurement/view_model/procurement_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ProcurementView extends GetView<ProcurementController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
          automaticallyImplyLeading: false,
          title: ListTile(
        leading: CircleAvatar(),
        title: Text("Abdur Rahman",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
        subtitle: Text("Purchase Co-ordinator",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff545454)),),
      )
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 48,

                child: TextFormField(
                  controller: controller.dateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    hint: Text("Today",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 14,color: Color(0xff737375)),),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Color(0xffF2F2F2))

                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),


                    ),

                    suffixIcon: SvgPicture.asset("assets/images/calendar.svg",height: 18,width: 18,),
                  ),
                  onTap: () async {
                    DateTime? pickedDate =  (await openCalendarBottomSheet())!;
                    if (pickedDate != null) {

                      controller.selectedDate = pickedDate;

                      controller.dateController.text = DateFormat("dd/MM/yyyy").format(pickedDate);
                    }

                  },
                ),
              ),
              SizedBox(height: 16,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(child: ProcurementCard.procurementDashBoardCard(icon: 'total_purchase.svg',title: "Purchase Value",amount: "৳1852"), ),
                  SizedBox(width: 8,),
                  Expanded(child: ProcurementCard.procurementDashBoardCard(icon: 'goods_purchase.svg',title:"Goods purchased",amount:"852"), )
        
              ],),
              SizedBox(height: 24,),
              Text("Purchase Orders",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
              SizedBox(height: 16,),
              ListView.builder(
                // padding: const EdgeInsets.all(12),
                itemCount:2,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  
                  return ProcurementCard.purchaseOrderCard();
                },
              ),
              SizedBox(height: 16,),
              Text("Purchase Co-Ordinators",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
              SizedBox(height: 16,),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Color(0xffF2F2F2)
                  )
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(32),
                      
                      child: Image.asset("assets/images/person.png"),),),
                    const SizedBox(width: 8,),
                    Expanded(
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Abdur Rahman",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),),
                            Text('Purchase Co-ordinator',style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff4C4C4C)),),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                              Text("PQ",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff999999))),
                              Text("Target",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff999999))),
                              Text("Performance",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xff999999))),
                            ],),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("234/3114"),
                                Text("৳234/৳3114"),
                                Text("234/3114"),
                              ],),

                          ],
                        ),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerRight,
                      child: Icon(Icons.more_horiz),)

                  ],
                ),
              )
        
              
            ],
          ),
        ),
      ),
    );
  }

}


Future<DateTime?> openCalendarBottomSheet() async {
  DateTime selectedDate = DateTime.now();

  var pickedDate = await Get.bottomSheet<DateTime>(
    Container(
      padding: const EdgeInsets.all(16),
      // margin: EdgeInsets.only(bottom: 300,top: 300),
      height: MediaQuery.of(Get.context!).size.height * 0.65,
      width: 350,
      decoration: const BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [


          ShowCalendar.calendar(
              height: 250,
              currentDate: selectedDate,
              onDateSelected: (date ) {
                selectedDate = date;
                print("Selected datee ${selectedDate}");
              },weekFormat: false),

          const SizedBox(height: 20),

        ],
      ),
    ),
    isScrollControlled: true,
  );

  return selectedDate;
}