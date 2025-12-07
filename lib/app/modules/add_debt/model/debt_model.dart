


import 'package:cloud_firestore/cloud_firestore.dart';

class DebtModel {

  final DateTime? createdAt;
  final String? debtTitle;
  final String? amount;
  final String? debtDate;
  final String? dueDate;
  final String? description;
  final double? paidAmt;
  final String? debtID;

  DebtModel(  {

    required this.createdAt,
    required  this.debtDate,
    required this.dueDate,
    required this.debtTitle,
    required this.amount,
    required this.description,
    this.paidAmt,
    this.debtID

  });


  Map<String, dynamic> toJson() {
    return {
      'createdAt':createdAt,
      'debtDate': debtDate,
      'dueDate':dueDate,
      'debtTitle': debtTitle,
      'amount': amount,
      'description':description,
      'paidAmt': paidAmt,
      'debtID':debtID,
    };
  }

  factory DebtModel.fromJson(Map<String, dynamic> json) {
    return DebtModel(
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      debtDate: json['debtDate'],
      dueDate: json['dueDate'],
      debtTitle: json['debtTitle'],
      amount: json['amount'],
      description: 'description',
      paidAmt: json['paidAmt'],
      debtID: json['debtID']
    );
  }
}