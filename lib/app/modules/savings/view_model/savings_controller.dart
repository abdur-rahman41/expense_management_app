import 'dart:ui';
import 'package:expense_management_app/app/common_widgets/error_message.dart';
import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../add_goal/model/goal_data_model.dart';

class SavingsController extends GetxController {
  RxDouble width = ((50 * 50) / 50).obs;
  RxDouble totalSalary = 0.0.obs;
  RxDouble totalExpense = 0.0.obs;
  RxList<GoalDataModel> totalGoalList = <GoalDataModel>[].obs;
  DateTime currentDate = DateTime.now();
  var selectedDate = DateTime.now().obs;
  RxMap<String, double> monthlyGoalList = <String, double>{}.obs;
  DatabaseService databaseService = DatabaseService();
  String? userID;


  @override
  Future<void> onInit() async {
    super.onInit();

    userID = await PreferenceManager.readData(key: 'user-id');

    if (userID == null || userID!.isEmpty) {
      Get.snackbar(
        'Error',
        'User not found. Please log in again.',
        backgroundColor: const Color(0xffFF0000),
        colorText: const Color(0xffFFFFFF),
      );
      return;
    }



    await fetchGoal();
    await fetchMonthlyGoal();
    fetchMonthlyExpense();
    fetchMonthlyIncome();
  }

  String formatDate(DateTime date) => DateFormat('dd MMMM yyyy').format(date);
  String formatMonth(DateTime date) => DateFormat('MMMM').format(date);
  String formatYear(DateTime date) => DateFormat('yyyy').format(date);

  Future<void> fetchGoal() async {
    if (userID == null) return;
    var goalList = await databaseService.getGoalList(userID!);
    totalGoalList.value =
        goalList.map((e) => GoalDataModel.fromJson(e)).toList();
    print("Goal list length ✅: ${totalGoalList.length}");
  }

  void updateGoalDetails(Map<String, String> updatedGoal, double totalAmount) {
    if (userID == null) {
      Get.snackbar(
        'Error',
        'No user found.',
        backgroundColor: const Color(0xffFF0000),
        colorText: const Color(0xffFFFFFF),
      );
      return;
    }

    if (totalAmount > totalSalary.value - totalExpense.value) {
      Get.snackbar(
        'Error',
        "You don't have enough savings amount.",
        backgroundColor: const Color(0xffFF0000),
        colorText: const Color(0xffFFFFFF),
      );
      return;
    }

    databaseService.updateMultipleSavingAmounts(userID!, updatedGoal);
  }

  Future<void> fetchMonthlyGoal() async {
    if (userID == null) return;
      monthlyGoalList.value = await databaseService.getMonthlyGoal(
      userID!,
      formatMonth(selectedDate.value),
      formatYear(selectedDate.value),
    );
    // monthlyGoal.value = res;
    print("Monthly Goal  ✅: ${monthlyGoalList.value}");
  }

  updaateGoalHistory(String goalId , double amount) async {
     await databaseService.addGoalHistory(userId: userID!, goalId: goalId, amount: amount);
  }
  fetchMonthlyExpense() async {
     totalExpense.value = await databaseService.getTotalMonthlyExpense(userID??'', selectedDate.value);
    print("Monthly expense: ${totalExpense.value}");
  }
  fetchMonthlyIncome() async {
     totalSalary.value = await databaseService.getTotalMonthlyIncome(userID??'', selectedDate.value);
    print("Monthly income: ${totalSalary.value}");
  }
}
