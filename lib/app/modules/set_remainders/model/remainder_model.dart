


import 'package:cloud_firestore/cloud_firestore.dart';

class RemainderModel {

  final DateTime? createdAt;
  final String? dueDate;
  final String? remainderDate;
  final String? selectedBill;
  final String? amount;
  final String? frequency;



  RemainderModel(   {

    required this.createdAt,
    required  this.remainderDate,
    required this.dueDate,
    required this.selectedBill,
    required this.amount,
    required this.frequency,

  });


  Map<String, dynamic> toJson() {
    return {
      'createdAt':createdAt,
      'remainderDate': remainderDate,
      'dueDate':dueDate,
      'selectedBill': selectedBill,
      'amount': amount,
      'incomeCategory': frequency,



    };
  }

  factory RemainderModel.fromJson(Map<String, dynamic> json) {
    return RemainderModel(
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      remainderDate: json['remainderDate'],
      dueDate: json['dueDate'],
      selectedBill: json['selectedBill'],
      amount: json['amount'],
      frequency:json['incomeCategory'],


    );
  }
}