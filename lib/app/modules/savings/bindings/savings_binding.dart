import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/login/view_model/login_controller.dart';
import 'package:expense_management_app/app/modules/savings/view_model/savings_controller.dart';
import 'package:get/get.dart';

class SavingsBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<SavingsController>(
          () => SavingsController(),
    );
  }

}