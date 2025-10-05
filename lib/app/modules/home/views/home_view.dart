
import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/common_widgets/button.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/login/views/login_view.dart';
import 'package:expense_management_app/app/modules/notifications/views/notifications_view.dart';
import 'package:expense_management_app/app/modules/overview/views/overview_view.dart';
import 'package:expense_management_app/app/modules/savings/views/savings_view.dart';
import 'package:expense_management_app/app/modules/settings/views/settings_view.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class HomeView extends GetView<HomeController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('Home page'),
      //   leading: CommonBackButton.backButton(onTap: (){Get.back();}
      //   ),
      // ),
      // body: PageView(
      //
      //   controller: controller.pageController,
      //   children: [
      //       OverviewView(),
      //       SavingsView(),
      //       NotificationsView(),
      //       SettingsView(),
      //
      //   ],
      // ),
      body:  PersistentTabView(context,
        controller: controller.tabController,
        screens: controller.buildScreens(),
        items: controller.navBarsItems(),
        navBarStyle: NavBarStyle.style15,
      ),


      // floatingActionButton: FloatingActionButton(
      //   child: Container(
      //     child: Icon(Icons.add),
      //   ),
      //     onPressed: (){}),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      //
    );
  }
  
}



