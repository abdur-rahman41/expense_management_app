import 'package:expense_management_app/app/modules/add_bill/view_model/add_bill_controller.dart';
import 'package:expense_management_app/app/modules/add_income_expense/view_model/add_icome_expense_controller.dart';
import 'package:expense_management_app/app/modules/entries/view_model/entries_controller.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/login/view_model/login_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:get/get.dart';

class AddBillBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<AddBillController>(
          () => AddBillController(),
    );
  }

}