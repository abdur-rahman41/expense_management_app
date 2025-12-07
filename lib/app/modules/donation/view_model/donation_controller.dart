import 'package:expense_management_app/app/data/service/firebase_service.dart';
import 'package:expense_management_app/app/data/service/preference_service.dart';
import 'package:expense_management_app/app/modules/donation/model/donation_mode.dart';
import 'package:get/get.dart';


class DonationController extends GetxController {
  var donations = <DonationModel>[].obs;
  var totalDonation = 0.0.obs;
  DatabaseService databaseService = DatabaseService();

  final userID =  PreferenceManager.readData(key: 'user-id');
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchDonation();


  }

  Future<void> submitDonation({
    required String title,
    required String recipient,
    required double amount,
    required String category,
    required String paymentMethod,
    required DateTime date,
    String? note,
  }) async {
    final newDonation = DonationModel(
      id: userID,
      title: title,
      recipient: recipient,
      amount: amount,
      category: category,
      paymentMethod: paymentMethod,
      date: date,
      note: note,
    );
    
    donations.add(newDonation);
   await databaseService.addDonation(newDonation.toJson(),userID);
    calculateTotalDonation();
  }
fetchDonation() async {
     var donation = await databaseService.getDonationList(userID);
    donations.value = donation.map((e)=>DonationModel.fromMap(e)).toList();
     calculateTotalDonation();
     print("Donation : ${donations.value}");
}
  Future<void> deleteDonation(String donationID) async {

    await databaseService.deleteDonation(userID, donationID);
    calculateTotalDonation();
  }

  void calculateTotalDonation() {
    totalDonation.value =
        donations.fold(0.0, (sum, item) => sum + item.amount);
  }
}
