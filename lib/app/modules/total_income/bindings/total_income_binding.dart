import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/login/view_model/login_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/modules/total_expenses/view_model/total_expenses_controller.dart';
import 'package:expense_management_app/app/modules/total_income/view_model/total_income_controller.dart';
import 'package:get/get.dart';

class TotalIncomeBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<TotalIncomeController>(
          () => TotalIncomeController(),
    );
  }

}