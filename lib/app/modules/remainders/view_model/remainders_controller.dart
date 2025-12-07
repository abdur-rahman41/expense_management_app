import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/set_remainders/model/remainder_model.dart';
import 'package:get/get.dart';

class RemaindersController extends GetxController{
  DatabaseService databaseService = DatabaseService();
  final userID = PreferenceManager.readData(key: 'user-id');
  RxList<RemainderModel> remainderList =  <RemainderModel>[].obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchRemainder();
  }


  fetchRemainder() async {
    print("remainder");
    var expenseList = await databaseService.getRemainderList(userID);

    remainderList.value =   expenseList.map((e)=> RemainderModel.fromJson(e) ).toList();
    print(" lenfth:${remainderList.length}");

  }
}