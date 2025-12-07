
import 'package:expense_management_app/app/modules/debt_details/view_model/debt_details_controller.dart';
import 'package:expense_management_app/app/modules/remainders/view_model/remainders_controller.dart';


import 'package:get/get.dart';

class DebtDetailsBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<DebtDetailsController>(
          () => DebtDetailsController(),
    );
  }

}