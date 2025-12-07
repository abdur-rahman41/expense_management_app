import 'package:expense_management_app/app/modules/settings/view_model/settings_controller.dart';
import 'package:expense_management_app/app/modules/update_goal/view_model/update_goal_controller.dart';
import 'package:get/get.dart';

class UpdateGoalBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<UpdateGoalController>(
          () => UpdateGoalController(),
    );
  }

}