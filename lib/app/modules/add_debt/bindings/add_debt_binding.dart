import 'package:expense_management_app/app/modules/add_debt/view_model/add_debt_controller.dart';
import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/login/view_model/login_controller.dart';
import 'package:expense_management_app/app/modules/notifications/view_model/notification_view_model.dart';

import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:expense_management_app/app/modules/set_remainders/view_model/set_remainders_controllers.dart';
import 'package:get/get.dart';

class AddDebtBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<AddDebtController>(
          () => AddDebtController(),
    );
  }

}