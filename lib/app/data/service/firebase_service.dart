
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DatabaseService{

  final _fire = FirebaseFirestore.instance;
  String formatDate(DateTime date) => DateFormat('dd MMMM yyyy').format(date);
  String formatMonth(DateTime date) => DateFormat('MMMM').format(date);
  String formatYear(DateTime date) => DateFormat('yyyy').format(date);
  Future<void> saveUser(Map<String, dynamic> userData) async {
    try {
      final user = await _fire.collection("users").doc(userData["uid"]).set(userData);

      print("User saved successfully");

    } catch (e) {
      rethrow;
    }
  }


  Future<Map<String, dynamic>?> loadUser(String uid) async {
    try {
      print("Load Users");
      final res = await _fire.collection("users").doc(uid).get();

      if (res.data() != null) {
        log("User fetched successfully");
        return res.data();
      }
    } catch (e) {
      rethrow;
    }
    return null;
  }

  Future<bool> addExpense(Map<String, dynamic> incomeDetails, String userId) async {
    try {
      var result =  await _fire
          .collection("expenseInformation")
          .doc(userId)
          .collection("expenseDetails")
          .add(incomeDetails);
      return true;

    } catch (e) {
      return false;
    }
  }

  Future<bool> addDebt(Map<String, dynamic> incomeDetails, String userId) async {
    try {
      var result =  await _fire
          .collection("debtInformation")
          .doc(userId)
          .collection("debtDetails")
          .add(incomeDetails);
      return true;

    } catch (e) {
      return false;
    }
  }


  Future<bool> addIncome(Map<String, dynamic> incomeDetails, String userId) async {
    try {
     var result =  await _fire
          .collection("incomeInformation")
          .doc(userId)
          .collection("incomeDetails")
          .add(incomeDetails);
     return true;

    } catch (e) {
      return false;
    }
  }

  Future<bool> addBudget(Map<String, dynamic> budgetDetails, String userId) async {
    try {
      var result =  await _fire
          .collection("budgetInformation")
          .doc(userId)
          .collection("budgetDetails")
          .add(budgetDetails);
      return true;

    } catch (e) {
      return false;
    }
  }
  Future<bool> addGoal(Map<String, dynamic> goalDetails, String userId) async {
    try {
      var result =  await _fire
          .collection("goalInformation")
          .doc(userId)
          .collection("goalDetails")
          .add(goalDetails);
      return true;

    } catch (e) {
      return false;
    }
  }

  Future<bool> addRemainder(Map<String, dynamic> remainderDetails, String userId) async {
    try {
      var result =  await _fire
          .collection("remainderInformation")
          .doc(userId)
          .collection("remainderDetails")
          .add(remainderDetails);
      return true;

    } catch (e) {
      return false;
    }
  }

  Future<bool> addInvest(Map<String, dynamic> investmentDetails, String userId) async {
    try {
      print("Investment details ${investmentDetails}");
      var result =  await _fire
          .collection("investInformation")
          .doc(userId)
          .collection("investmentDetails")
          .add(investmentDetails);

      return true;

    } catch (e) {
      return false;
    }
  }

  Future<bool> addDonation(Map<String, dynamic> donationDetails, String userId) async {
    try {

      var result =  await _fire
          .collection("donationInformation")
          .doc(userId)
          .collection("donationDetails")
          .add(donationDetails);

      return true;

    } catch (e) {
      return false;
    }
  }
  Future<bool> addNewBill(Map<String, dynamic> billDetails, String userId) async {
    try {
      var result =  await _fire
          .collection("billInformation")
          .doc(userId)
          .collection("billDetails")
          .add(billDetails);
        print(result.snapshots().length);
      return true;

    } catch (e) {
      return false;
    }
  }
  Future<double> getTotalIncome(String userId) async {
    double total = 0;
    try {
      final snapshot = await _fire
          .collection("incomeInformation")
          .doc(userId)
          .collection("incomeDetails")
          .get();


      for (var doc in snapshot.docs) {
        // print(doc.data()["amount"]);
       String amount = doc.data()["amount"];
        total += double.tryParse(amount) ?? 0;

      }

      // print("✅ Total Income = $total");
      return total;
    } catch (e) {
      print("❌ Error fetching income details: $e");
      rethrow;
    }
  }


  Future<double> getMonthlySalary(String userId) async {
    double total = 0;
    try {
      final snapshot = await _fire
          .collection("incomeInformation")
          .doc(userId)
          .collection("incomeDetails")
          .where('isMonthlySalary',isEqualTo: true)
          .get();


      for (var doc in snapshot.docs) {
        // print(doc.data()["amount"]);
        String amount = doc.data()["amount"];
        total += double.tryParse(amount) ?? 0;

      }

       print("✅ Total Monthly Income = $total");
      return total;
    } catch (e) {
      print("❌ Error fetching income details: $e");
      rethrow;
    }
  }


  Future<double> getTotalExpense(String userId) async {
    double total = 0;
    try {
      final snapshot = await _fire
          .collection("expenseInformation")
          .doc(userId)
          .collection("expenseDetails")
          .get();


      for (var doc in snapshot.docs) {
        print(doc.data()["amount"]);
        String amount = doc.data()["amount"];
        total += double.tryParse(amount) ?? 0;

      }

      print("✅ Total Expense = $total");
      return total;
    } catch (e) {
      print("❌ Error fetching expense details: $e");
      rethrow;
    }
  }

  Future<List<Map<String,dynamic>>> getExpenseList(String userId) async {
    double total = 0;
    try {
      final res = await _fire
          .collection("expenseInformation")
          .doc(userId)
          .collection("expenseDetails")
          .get();


      print("✅  Expense List = $total");
      return res.docs.map((e) => e.data()).toList();
    } catch (e) {
      print("❌ Error fetching expense details: $e");
      rethrow;
    }
  }

  Future<List<Map<String,dynamic>>> getIncomeList(String userId) async {
    double total = 0;
    try {
      final res = await _fire
          .collection("incomeInformation")
          .doc(userId)
          .collection("incomeDetails")
          .get();


      print("✅  Income List = $total");
      return res.docs.map((e) => e.data()).toList();
    } catch (e) {
      print("❌ Error fetching income details: $e");
      rethrow;
    }
  }


  Future<List<Map<String,dynamic>>> getSpecificExpenseList(String userId, DateTime date) async {
    double total = 0;
    try {
      final startOfDay = DateTime(date.year, date.month, date.day, 0, 0, 0);
      final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

      final res = await _fire
          .collection("expenseInformation")
          .doc(userId)
          .collection("expenseDetails")
          .where("createdAt", isGreaterThanOrEqualTo: startOfDay)
          .where("createdAt", isLessThanOrEqualTo: endOfDay)
          .get();

      print("✅ specific Expense List = ${res.docs}");
      return res.docs.map((e) => e.data()).toList();
    } catch (e) {
      print("❌ Error fetching expense details: $e");
      rethrow;
    }
  }


  Future<double> getTotalMonthlyExpense(String userId, DateTime date) async {

    double total = 0;
    try {
      final startOfDay = DateTime(date.year, date.month,);
      final endOfDay = DateTime(date.year, date.month,);

      final res = await _fire
          .collection("expenseInformation")
          .doc(userId)
          .collection("expenseDetails")
          // .where("createdAt", isGreaterThanOrEqualTo: startOfDay)
          // .where("createdAt", isLessThanOrEqualTo: endOfDay)
          .get();

      for (var doc in res.docs) {
        var data = doc.data();
        var selectedDate = data["selectedDate"] ?? "";
        // Example: "06 October 2025"
        if (selectedDate.contains(formatMonth(date)) && selectedDate.contains(formatYear(date))) {
          double amount = double.tryParse(data["amount"] ?? "0") ?? 0;
          total += amount;
        }
      }
      print("✅ Total monthly expense = ${total}");

      return total;
    } catch (e) {
      print("❌ Error fetching total monthly expense : $e");
      rethrow;
    }
  }
  Future<double> getTotalMonthlyIncome(String userId, DateTime date) async {
    double total = 0;
    try {
      final startOfDay = DateTime(date.year, date.month, date.day, 0, 0, 0);
      final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

      final res = await _fire
          .collection("incomeInformation")
          .doc(userId)
          .collection("incomeDetails")
          // .where("createdAt", isGreaterThanOrEqualTo: startOfDay)
          // .where("createdAt", isLessThanOrEqualTo: endOfDay)
          .get();

      for (var doc in res.docs) {
        var data = doc.data();
        var selectedDate = data["selectedDate"] ?? "";
        // Example: "06 October 2025"
        if (selectedDate.contains(formatMonth(date)) && selectedDate.contains(formatYear(date))) {
          double amount = double.tryParse(data["amount"] ?? "0") ?? 0;
          total += amount;
        }
      }




      print("✅ Total monthly income = ${total}");
      return total;
    } catch (e) {
      print("❌ Error fetching total monthly income : $e");
      rethrow;
    }
  }
  Future<List<Map<String,dynamic>>> getRemainderList(String userId) async {

    try {
      final res = await _fire
          .collection("remainderInformation")
          .doc(userId)
          .collection("remainderDetails")
          .get();


      print("✅  Remainder List ");
      return res.docs.map((e) => e.data()).toList();
    } catch (e) {
      print("❌ Error fetching Remainder details: $e");
      rethrow;
    }
  }

  Future<List<Map<String,dynamic>>> getDonationList(String userId) async {

    try {
      final res = await _fire
          .collection("donationInformation")
          .doc(userId)
          .collection("donationDetails")
          .get();

      final donationList = res.docs.map((doc) {
        return{
          ...doc.data(),
          'id':doc.id
        };
      }).toList();



      print("✅  Donation List ");
      // return res.docs.map((e) => e.data()).toList();
      return donationList;
    } catch (e) {
      print("❌ Error fetching Donation details: $e");
      rethrow;
    }
  }

  Future<List<Map<String,dynamic>>> getInvestmentList(String userId) async {

    try {
      final res = await _fire
          .collection("investInformation")
          .doc(userId)
          .collection("investmentDetails")
          .get();


      print("✅  Investment List ");
      print(res.docs.length);
      return res.docs.map((e) => e.data()).toList();
    } catch (e) {
      print("❌ Error fetching Investment details: $e");
      rethrow;
    }
  }
  Future<List<Map<String,dynamic>>> getBudgetList(String userId) async {

    try {
      final res = await _fire
          .collection("budgetInformation")
          .doc(userId)
          .collection("budgetDetails")
          .get();


      print("✅  Budget List ");
      return res.docs.map((e) => e.data()).toList();
    } catch (e) {
      print("❌ Error fetching Budget details: $e");
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getDebtList(String userId) async {
    double total = 0;
    try {
      final res = await _fire
          .collection("debtInformation")
          .doc(userId)
          .collection("debtDetails")
          .get();

      var goalList = res.docs.map((doc) {

        var data = doc.data();

        print(doc.id);
        return {
          ...data,
          'debtID': doc.id,
        };
      }).toList();



      // print("✅ Goal List = $goalList");
      return goalList;
    } catch (e) {
      print("❌ Error fetching goal details: $e");
      rethrow;
    }
  }




  Future<List<Map<String,dynamic>>> getSavingsList(String userId) async {

    try {
      final res = await _fire
          .collection("remainderInformation")
          .doc(userId)
          .collection("remainderDetails")
          .get();


      print("✅  Remainder List ");
      return res.docs.map((e) => e.data()).toList();
    } catch (e) {
      print("❌ Error fetching Remainder details: $e");
      rethrow;
    }
  }
  Future<List<Map<String, dynamic>>> getBillList(String uid) async {
    try {
      final res = await _fire
          .collection("billInformation")
          .doc(uid)
          .collection("billDetails")
          .get();


      final billList = res.docs.map((doc) {
        return{
          ...doc.data(),
          'id':doc.id
        };
      }).toList();

      return billList;
    } catch (e) {
      rethrow;
    }
  }
  Future<void> deleteBill(String uid, String billId) async {
    try{
      await FirebaseFirestore.instance
          .collection("billInformation")
          .doc(uid)
          .collection("billDetails")
          .doc(billId)
          .delete();
    }
    catch(e)
    {
      print("❌ Error deleting bill from list: $e");
      rethrow;
    }
  }
  Future<void> deleteDonation(String uid, String donationID) async {
    try{
      await FirebaseFirestore.instance
          .collection("donationInformation")
          .doc(uid)
          .collection("donationDetails")
          .doc(donationID)
          .delete();
    }
    catch(e)
    {
      print("❌ Error deleting bill from list: $e");
      rethrow;
    }
  }
  Future<void> updateBill(String uid, String billId, Map<String, dynamic> updatedData) async {
    try {
      await FirebaseFirestore.instance
          .collection("billInformation")
          .doc(uid)
          .collection("billDetails")
          .doc(billId)
          .update(updatedData);

      print("✅ Bill updated successfully!");
    } catch (e) {
      print("❌ Error updating bill: $e");
      rethrow;
    }
  }



  Future<List<Map<String, dynamic>>> getGoalList(String userId) async {
    double total = 0;
    try {
      final res = await _fire
          .collection("goalInformation")
          .doc(userId)
          .collection("goalDetails")
          .get();

      var goalList = res.docs.map((doc) {

        var data = doc.data();

        print(doc.id);
        return {
          ...data,
          'id': doc.id,
        };
      }).toList();



      // print("✅ Goal List = $goalList");
      return goalList;
    } catch (e) {
      print("❌ Error fetching goal details: $e");
      rethrow;
    }
  }

  Stream<QuerySnapshot<Map<String,dynamic>>> getExpenseListSnapshot(String userId) {
    double total = 0;
    try {
      final res =  _fire
          .collection("expenseInformation")
          .doc(userId)
          .collection("expenseDetails")
          .snapshots();


      return res;

      print("✅  Expense List Stream = $total");

    } catch (e) {
      print("❌ Error fetching expense details Stream: $e");
      rethrow;
    }
  }

  Future<void> updateMultipleSavingAmounts(
      String userId, Map<String, String> updates) async {
    try {
      final batch = _fire.batch();

      final goalDetailsRef = _fire
          .collection('goalInformation')
          .doc(userId)
          .collection('goalDetails');

      updates.forEach((subDocId, newAmount) {
        final docRef = goalDetailsRef.doc(subDocId);
        batch.update(docRef, {'savingsAmount': newAmount});
      });

      await batch.commit();

      print("✅ All savingAmt fields updated successfully for user: $userId");
    } catch (e) {
      print("❌ Error updating savingAmt fields: $e");
    }
  }



  Future<Map<String, double>> getMonthlyGoal(
      String uid, String month, String year) async {
    try {
      final res = await FirebaseFirestore.instance
          .collection("goalInformation")
          .doc(uid)
          .collection("goalDetails")
          .get();

      double totalAmount = 0;
      double totalSavingsAmount = 0;

      for (var doc in res.docs) {
        var data = doc.data();
        var selectedDate = data["selectedDate"] ?? "";
        // Example: "06 October 2025"
        if (selectedDate.contains(month) && selectedDate.contains(year)) {
          double amount = double.tryParse(data["amount"] ?? "0") ?? 0;
          double savings = double.tryParse(data["savingsAmount"] ?? "0") ?? 0;
          totalAmount += amount;
          totalSavingsAmount += savings;
        }
      }

      return {
        // "month": "$month $year",
        "totalAmount": totalAmount,
        "totalSavingsAmount": totalSavingsAmount,
      };
    } catch (e) {
      print("Error fetching monthly data: $e");
      return {};
    }
  }



  Future<Map<String, double>> getExpenseSumByCategory(String userId) async {
    try {


      final res = await FirebaseFirestore.instance
          .collection("expenseInformation")
          .doc(userId)
          .collection("expenseDetails")
          .orderBy('amount', descending: true)
          .get();
      List<QueryDocumentSnapshot> snapshot = res.docs;

      snapshot.sort((a, b) {
        double amountA = double.tryParse(a['amount']) ?? 0;
        double amountB = double.tryParse(b['amount']) ?? 0;
        return amountB.compareTo(amountA);
      });

      double total = 0.0;
      int others =0;
      Map<String, double> categoryTotals = {};

      for (var doc in snapshot) {
        var data = doc.data() as Map<String, dynamic>;
        print(data);
        if(others<3)
          {
            String category = data['expenseCategory'] ?? 'Unknown';
            double amount = double.tryParse(data["amount"] ?? "0") ?? 0;
            categoryTotals[category] = (categoryTotals[category] ?? 0) + amount;
          }
        else
          {

            double amount = double.tryParse(data["amount"] ?? "0") ?? 0;
            total+=amount;
          }
         print("Count ${others}");
        others++;
      }
      print("total = ${total}");
       categoryTotals['others_amount']=total;

      return categoryTotals;
    } catch (e) {
      print('🔥 Error fetching expense data: $e');
      return {};
    }
  }



  Future<void> addGoalHistory({
    required String userId,
    required String goalId,
    required double amount,
  }) async {
    final docRef = FirebaseFirestore.instance
        .collection('goalInformation')
        .doc(userId)
        .collection('goalDetails')
        .doc(goalId);

    final now = DateTime.now();

    await docRef.update({
      'history': FieldValue.arrayUnion([
        {
          'dateTime': now.toIso8601String(),
          'amount': amount,
        }
      ])
    });
  }


  Future<bool> addDebtHistory({
    required String userId,
    required String debtId,
    required double amount,
  }) async {
    try{

      final docRef = FirebaseFirestore.instance
          .collection('debtInformation')
          .doc(userId)
          .collection('debtDetails')
          .doc(debtId);

      final now = DateTime.now();

      await docRef.update({
        'history': FieldValue.arrayUnion([
          {
            'dateTime': now.toString(),
            'amount': amount,
          }
        ])
      });
      return true;

    }
    catch(e){
       return false;
    }

  }


  Future<bool> updateDebtPayment({
    required String userId,
    required String goalId,
    required double amount,
  }) async {
    try{

      final docRef = FirebaseFirestore.instance
          .collection('debtInformation')
          .doc(userId)
          .collection('debtDetails')
          .doc(goalId);

      await docRef.update({
        'paidAmt':amount
      });
      return true;

    }
    catch(e){
      return false;
    }

  }
  Future<List<Map<String, dynamic>>> getGoalHistory({
    required String userId,
    required String goalId,
  }) async {
    final docRef = FirebaseFirestore.instance
        .collection('goalInformation')
        .doc(userId)
        .collection('goalDetails')
        .doc(goalId);

    final docSnapshot = await docRef.get();

    if (docSnapshot.exists) {
      final data = docSnapshot.data();
      if (data != null && data['history'] != null) {
        print("data: ${data['history']}");

        return List<Map<String, dynamic>>.from(data['history']);
      }
    }

    return [];
  }

  Future<List<Map<String, dynamic>>> getDebtHistory({
    required String userId,
    required String goalId,
  }) async {
    final docRef = FirebaseFirestore.instance
        .collection('debtInformation')
        .doc(userId)
        .collection('debtDetails')
        .doc(goalId);

    final docSnapshot = await docRef.get();

    if (docSnapshot.exists) {
      final data = docSnapshot.data();
      if (data != null && data['history'] != null) {
        print("data: ${data['history']}");

        return List<Map<String, dynamic>>.from(data['history']);
      }
    }

    return [];
  }



  Future<Map<String, dynamic>?> getLatestDebtHistoryByDate({
    required String userId,
    required String goalId,
    required DateTime targetDate,
  }) async {
    final docRef = FirebaseFirestore.instance
        .collection('debtInformation')
        .doc(userId)
        .collection('debtDetails')
        .doc(goalId);

    final docSnapshot = await docRef.get();
    if (!docSnapshot.exists) return null;

    final data = docSnapshot.data();
    if (data == null || data['history'] == null) return null;

    final List<dynamic> historyList = data['history'];


    final validHistory = historyList.where((entry) {
      final dt = entry['dateTime'];
      if (dt == null) return false;
      final entryDate = _parseDateTime(dt);
      return entryDate.isBefore(targetDate) || (entryDate.day==targetDate.day);
    }).toList();


    if (validHistory.isEmpty) return null;


    validHistory.sort((a, b) {
      final dateA = _parseDateTime(a['dateTime']);
      final dateB = _parseDateTime(b['dateTime']);
      return dateB.compareTo(dateA);
    });


    final latestEntry = Map<String, dynamic>.from(validHistory.first);
    print("Latest entry found for $targetDate → $latestEntry");
    return latestEntry;
  }

  Future<Map<String, dynamic>?> getLatestDebtHistory({
    required String userId,
    required String goalId,
  }) async {
    final docRef = FirebaseFirestore.instance
        .collection('debtInformation')
        .doc(userId)
        .collection('debtDetails')
        .doc(goalId);

    final docSnapshot = await docRef.get();

    if (!docSnapshot.exists) return null;

    final data = docSnapshot.data();
    if (data == null || data['history'] == null) return null;

    final List<dynamic> historyList = data['history'];

    // Filter out entries with invalid or null dateTime
    final validHistory = historyList.where((entry) {
      final dt = entry['dateTime'];
      return dt != null && (dt is Timestamp || dt is String);
    }).toList();

    if (validHistory.isEmpty) return null;


    Map<String, dynamic> latestEntry = validHistory.first;
    DateTime latestDate = _parseDateTime(latestEntry['dateTime']);

    for (var entry in validHistory) {
      final entryDate = _parseDateTime(entry['dateTime']);
      if (entryDate.isAfter(latestDate)) {
        latestDate = entryDate;
        latestEntry = Map<String, dynamic>.from(entry);
      }
    }

    return latestEntry;
  }


  DateTime _parseDateTime(dynamic dt) {
    if (dt is Timestamp) return dt.toDate();
    if (dt is String) return DateTime.tryParse(dt) ?? DateTime(1970);
    return DateTime(1970);
  }






  Future<List<Map<String, dynamic>>> getSortedIncomeAndExpense({
    required String userId,
  }) async {


    try{


      List<Map<String, dynamic>> combinedList = [];


      final expenseSnapshot = await _fire
          .collection('expenseInformation')
          .doc(userId)
          .collection('expenseDetails')
          .get();

      for (var doc in expenseSnapshot.docs) {
        print(doc.data()["amount"]);
        combinedList.add({
          'type': 'Expense',
          ...doc.data(),
        });
      }


      final incomeSnapshot = await _fire
          .collection('incomeInformation')
          .doc(userId)
          .collection('incomeDetails')
          .get();

      for (var doc in incomeSnapshot.docs) {
        print(doc.data());
        combinedList.add({
          'type': 'Income',
          ...doc.data(),
        });
      }

      combinedList.sort((a, b) {
        final aTimestamp = a['createdAt'];
        final bTimestamp = b['createdAt'];

        DateTime aTime = aTimestamp is Timestamp
            ? aTimestamp.toDate()
            : DateTime.fromMillisecondsSinceEpoch(0);

        DateTime bTime = bTimestamp is Timestamp
            ? bTimestamp.toDate()
            : DateTime.fromMillisecondsSinceEpoch(0);

        return bTime.compareTo(aTime);
      });

      print("✅ Combined list length: ${combinedList.length}");
      // print(incomeSnapshot.docs.first);
      print("combined list length ${combinedList.length}");

      return combinedList;

    }
    catch(e){
      print("❌ Error fetching transaction: $e");
      rethrow;
    }

  }



  Future<List<Map<String, dynamic>>> getMonthlySortedIncomeAndExpense({required String userId, required DateTime date}) async {


    try{

      List<Map<String, dynamic>> combinedList = [];


      final expenseSnapshot = await _fire
          .collection('expenseInformation')
          .doc(userId)
          .collection('expenseDetails')
          .get();

      for (var doc in expenseSnapshot.docs) {
        print(doc.data()["amount"]);
        var data = doc.data();
        var selectedDate = data["selectedDate"] ?? "";
        // Example: "06 October 2025"
        if (selectedDate.contains(formatMonth(date)) && selectedDate.contains(formatYear(date))) {
          combinedList.add({
            'type': 'Expense',
            ...doc.data(),
          });
        }

      }


      final incomeSnapshot = await _fire
          .collection('incomeInformation')
          .doc(userId)
          .collection('incomeDetails')
          .get();

      for (var doc in incomeSnapshot.docs) {

        var data = doc.data();
        var selectedDate = data["selectedDate"] ?? "";
        // Example: "06 October 2025"
        if (selectedDate.contains(formatMonth(date)) && selectedDate.contains(formatYear(date))) {
          combinedList.add({
            'type': 'Income',
            ...doc.data(),
          });
        }
      }

      combinedList.sort((a, b) {
        final aTimestamp = a['createdAt'];
        final bTimestamp = b['createdAt'];

        DateTime aTime = aTimestamp is Timestamp
            ? aTimestamp.toDate()
            : DateTime.fromMillisecondsSinceEpoch(0);

        DateTime bTime = bTimestamp is Timestamp
            ? bTimestamp.toDate()
            : DateTime.fromMillisecondsSinceEpoch(0);

        return bTime.compareTo(aTime);
      });

      return combinedList;

    }
    catch(e){
      print("❌ Error fetching transaction: $e");
      rethrow;
    }

  }



}