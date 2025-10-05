
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService{

  final _fire = FirebaseFirestore.instance;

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

  Future<double> getTotalIncome(String userId) async {
    double total = 0;
    try {
      final snapshot = await _fire
          .collection("incomeInformation")
          .doc(userId)
          .collection("incomeDetails")
          .get();


      for (var doc in snapshot.docs) {
        print(doc.data()["amount"]);
       String amount = doc.data()["amount"];
        total += double.tryParse(amount) ?? 0;

      }

      print("✅ Total Income = $total");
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


      // for (var doc in snapshot.docs) {
      //   print(doc.data()["amount"]);
      //   String amount = doc.data()["amount"];
      //   total += double.tryParse(amount) ?? 0;
      //
      // }

      print("✅  Expense List = $total");
      return res.docs.map((e) => e.data()).toList();
    } catch (e) {
      print("❌ Error fetching expense details: $e");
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


      // for (var doc in snapshot.docs) {
      //   print(doc.data()["amount"]);
      //   String amount = doc.data()["amount"];
      //   total += double.tryParse(amount) ?? 0;
      //
      // }
      return res;

      print("✅  Expense List Stream = $total");

    } catch (e) {
      print("❌ Error fetching expense details Stream: $e");
      rethrow;
    }
  }






  Future<List<Map<String, dynamic>>> getSortedIncomeAndExpense({
    required String expenseDocId,
    required String incomeDocId,
  }) async {


    List<Map<String, dynamic>> combinedList = [];

    // Fetch expenseDetails from the given document ID
    final expenseSnapshot = await _fire
        .collection('ExpenseInformation')
        .doc(expenseDocId)
        .collection('expenseDetails')
        .get();

    for (var doc in expenseSnapshot.docs) {
      combinedList.add({
        'type': 'expense',
        ...doc.data(),
      });
    }

    // Fetch incomeDetails from the given document ID
    final incomeSnapshot = await _fire
        .collection('IncomeInformation')
        .doc(incomeDocId)
        .collection('incomeDetails')
        .get();

    for (var doc in incomeSnapshot.docs) {
      combinedList.add({
        'type': 'income',
        ...doc.data(),
      });
    }

    // Sort by createdAt (descending: newest first)
    combinedList.sort((a, b) {
      final aTime = (a['createdAt'] as Timestamp).toDate();
      final bTime = (b['createdAt'] as Timestamp).toDate();
      return bTime.compareTo(aTime);
    });

    return combinedList;
  }



}