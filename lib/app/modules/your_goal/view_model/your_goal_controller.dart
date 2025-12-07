import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/add_goal/model/goal_data_model.dart';
import 'package:get/get.dart';

class YourGoalController extends GetxController{

  RxDouble height = (( 200*300)/500).obs ;
  RxList<GoalDataModel> totalGoalList =  <GoalDataModel>[].obs;

  DatabaseService databaseService = DatabaseService();
  final userID = PreferenceManager.readData(key: 'user-id');
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchGoal();
  }


  fetchGoal() async {
    var goalList = await databaseService.getGoalList(userID);

    totalGoalList.value =   goalList.map((e)=> GoalDataModel.fromJson(e) ).toList();
    // print(" lenfth:${totalExpenseList.length}");

  }
}