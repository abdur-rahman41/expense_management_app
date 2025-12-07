import 'package:expense_management_app/app/modules/Budget/view_model/budget_controller.dart';
import 'package:expense_management_app/app/modules/add_budget/view_model/add_budget_controller.dart';
import 'package:expense_management_app/app/modules/add_expense/view_model/add_expense_controller.dart';
import 'package:expense_management_app/app/modules/add_income/view_model/add_income_controller.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/login/view_model/login_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:get/get.dart';

class BudgetBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<BudgetController>(
          () => BudgetController(),
    );
  }

}