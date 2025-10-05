import 'package:expense_management_app/app/modules/add_income_expense/view_model/add_icome_expense_controller.dart';
import 'package:expense_management_app/app/modules/add_income_expense/views/add_income_expense_view.dart';
import 'package:expense_management_app/app/modules/home/views/home_view.dart';
import 'package:expense_management_app/app/modules/login/views/login_view.dart';
import 'package:expense_management_app/app/modules/overview/view_model/overview_controller.dart';
import 'package:expense_management_app/app/modules/overview/views/overview_view.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/modules/savings/views/savings_view.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../notifications/views/notifications_view.dart';
import '../../settings/views/settings_view.dart';

class HomeController extends GetxController{

  RxInt selectedIndex = 0.obs;
  final PageController pageController = PageController(initialPage: 0);



  void onInit() {
    super.onInit();
    Get.put(OverviewController());
    Get.put(OverviewController());
    Get.put(AddIncomeExpenseController());
    Get.put(SavingsController());
  }

  PersistentTabController tabController = PersistentTabController(initialIndex: 0);

  List<Widget> buildScreens() {
    return [
      OverviewView(),
       // HomeView(),
      SavingsView(),
      AddIncomeExpenseView(),

      NotificationsView(),
      SettingsView()
    ];
  }
  List<PersistentBottomNavBarItem> navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.home),
        // title: ("Home"),
        activeColorPrimary: Color(0xFF0C3DE9),
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.assignment_turned_in_outlined),
        // title: ("Saving"),
        activeColorPrimary: Color(0xFF0C3DE9),
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        onPressed: (index){
            print("Selected Index ${tabController.index}");
          if(tabController.index ==  0)
            {
              Get.toNamed(Routes.ADD_INCOME_EXPENSE);
            }
            else if( tabController.index == 1)
              {
                Get.toNamed(Routes.ADD_GOAL);
              }
            else if (tabController.index == 4)
              {
                Get.toNamed(Routes.SET_REMAINDERS);
              }
            // else if( tabController.index == 4)
            //   {
            //     Get.toNamed(Routes.NOTIFICATION);
            //   }
        },

        icon: Container(child: const Icon(Icons.add,color: Colors.white,)),
        // title: ("Add"),
        activeColorPrimary: Color(0xff204AEF),
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.notifications),
        // title: ("Notifications"),
        activeColorPrimary: Color(0xFF0C3DE9),
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.settings),
        // title: ("Settings"),
        activeColorPrimary: Color(0xFF0C3DE9),
        inactiveColorPrimary: Colors.grey,
      ),
    ];
  }


  void onItemTapped(int index) {
   selectedIndex.value = index;
   pageController.jumpToPage(index);
  }



}