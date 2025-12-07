import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/login/models/user_model.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {

  DatabaseService databaseService = DatabaseService();
  final userID = PreferenceManager.readData(key: 'user-id');
  Rxn<UserModel> user = Rxn<UserModel>();

  
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchUser();

  }
  fetchUser() async {
    var result = await databaseService.loadUser(userID);
    if (result != null) {
      print(result.length);
      user.value = UserModel.fromJson(result);
    }
  }

}