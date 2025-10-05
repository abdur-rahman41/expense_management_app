import 'package:get/get.dart';

class TotalExpensesController extends GetxController{

  // var currentDate = DateTime(2025, 9, 15).obs;
  DateTime currentDate = DateTime.now();
  DateTime selectedDate = DateTime.now();
  RxInt selectedTab = 0.obs;
}