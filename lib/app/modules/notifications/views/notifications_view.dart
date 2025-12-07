
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/notificaations_carts.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class NotificationsView extends GetView<NotificationsController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text('Notifications',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600),),


        ),
      body: SingleChildScrollView(
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: 16,vertical: 20),
          child:  ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
        
            itemCount: 20,
            itemBuilder: (context, index) {
              return NotificationsCarts.notificationCart();
        
            },
          ),
        ),
      )
    );
  }

}