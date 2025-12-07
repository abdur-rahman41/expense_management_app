import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_goal/model/goal_data_model.dart';
import 'package:get/get.dart';

class UpdateGoalController extends GetxController{
  DatabaseService databaseService = DatabaseService();
 String? userID ;
 String? goalId;
 RxDouble savingsAmt = 0.0.obs;
  RxList<Map<String, dynamic>> goalHistoryList = <Map<String, dynamic>>[].obs;
  RxList<GoalDataModel> totalGoalList = <GoalDataModel>[].obs;


  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    userID = await PreferenceManager.readData(key: 'user-id');
    goalId = Get.arguments[0] as String;
    totalGoalList = Get.arguments[1] as RxList<GoalDataModel>;
    fetchGoalHistory();
    // fetchGoal();
  }


  fetchGoalHistory() async {

      goalHistoryList.value = await  databaseService.getGoalHistory(userId: userID??'', goalId: goalId??'');
     // print("History : ${goalHistoryList.length}");
  }
  // Future<void> fetchGoal() async {
  //   if (userID == null) return;
  //   var goalList = await databaseService.getGoalList(userID!);
  //   totalGoalList.value =
  //       goalList.map((e) => GoalDataModel.fromJson(e)).toList();
  //   print("Goal list length: ${totalGoalList.length}");
  // }



  updaateGoalHistory(String goalId , double amount,) async {

     Map<String,String>updatedGoal={};
    double total = goalHistoryList.fold(0.0, (sum, goal) {
      var amount = goal['amount'];
      return sum + ((amount is int) ? amount.toDouble() : (amount ?? 0.0));
    });
    total+=amount;
    updatedGoal[goalId]= total.toString();
      // print("updated goal : ${updatedGoal}");


    await databaseService.addGoalHistory(userId: userID!, goalId: goalId, amount: amount);
   await databaseService.updateMultipleSavingAmounts(userID!, updatedGoal);
  }

}