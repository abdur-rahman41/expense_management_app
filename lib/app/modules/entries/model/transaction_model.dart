


import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionModel {
  final DateTime? createdAt;
  final String? selectedDate;
  final String? title;
  final String? amount;
  final String? payment;
  final String? incomeCategory;
  final String? expenseCategory;
  final String? type;

  TransactionModel(   {
    required this.createdAt,
    required this.selectedDate,
    required this.title,
    required this.amount,
    required this.incomeCategory,
    required this.payment,
    required this.expenseCategory,
    required  this.type,

  });


  Map<String, dynamic> toJson() {
    return {
      'createdAt':createdAt,
      'selectedDate': selectedDate,
      'title': title,
      'amount': amount,
      'payment': payment,
      'incomeCategory': incomeCategory,
      'expenseCategory': expenseCategory,
      'type': type

    };
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      selectedDate: json['selectedDate'],
      title: json['title'],
      amount: json['amount'],
      incomeCategory:json['incomeCategory'],
      payment: json['payment'],
      expenseCategory: json['expenseCategory'],
      type: json['type']
    );
  }
}