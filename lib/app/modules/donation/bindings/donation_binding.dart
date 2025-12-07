import 'package:expense_management_app/app/modules/add_goal/view_model/add_goal_controller.dart';
import 'package:expense_management_app/app/modules/debt/view_model/debt_controller.dart';
import 'package:expense_management_app/app/modules/donation/view_model/donation_controller.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/investment/view_model/investment_controller.dart';
import 'package:expense_management_app/app/modules/login/view_model/login_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:get/get.dart';

class DonationBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<DonationController>(
          () => DonationController(),
    );
  }

}