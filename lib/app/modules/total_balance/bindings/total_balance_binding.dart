import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/login/view_model/login_controller.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/modules/total_balance/view_model/total_balance_controller.dart';
import 'package:get/get.dart';

class TotalBalanceBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<TotalBalanceController>(
          () => TotalBalanceController(),
    );
  }

}