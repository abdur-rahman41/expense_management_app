import 'package:expense_management_app/app/modules/home/view_model/home_controller.dart';
import 'package:expense_management_app/app/modules/login/view_model/login_controller.dart';
import 'package:expense_management_app/app/modules/procurement/view_model/procurement_view_model.dart';
import 'package:get/get.dart';

class ProcurementBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ProcurementController>(
          () => ProcurementController(),
    );
  }

}