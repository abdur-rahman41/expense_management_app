import 'package:cloud_firestore/cloud_firestore.dart';

class ExpenseModel {
  final DateTime? createdAt ;
  final String? selectedDate;
  final String? expenseTitle;
  final String? amount;
  final String? payment;
  final String? expenseCategory;
  

  ExpenseModel( {
    required  this.createdAt,
    required this.selectedDate,
    required this.expenseTitle,
    required this.amount,
    required  this.payment,
    required this.expenseCategory,

  });


  Map<String, dynamic> toJson() {
    return {
      'createdAt': createdAt,
      'selectedDate': selectedDate,
      'title': expenseTitle,
      'amount': amount,
      'payment':payment,
      'expenseCategory': expenseCategory,
    };
  }

  factory ExpenseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseModel(
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      selectedDate: json['selectedDate'],
      expenseTitle: json['title'],
      amount: json['amount'],
      expenseCategory:json['expenseCategory'],
      payment:json['payment'],
    );
  }
}