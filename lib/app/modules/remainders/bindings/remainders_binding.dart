
import 'package:expense_management_app/app/modules/remainders/view_model/remainders_controller.dart';


import 'package:get/get.dart';

class RemaindersBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<RemaindersController>(
          () => RemaindersController(),
    );
  }

}