import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();
enum TransactionType {
  income,
  expense
}

enum Categories {
  foodAndDrinks(
    color: Color(0xFFFFF3C4)
  ),
  work(
    color: Color(0xFFE0F7FA)
  ),
  transport(
    color: Color(0xFFE0F2FE)
  ),
  carExpenses(
    color: Color(0xFFDBEAFE)
  ),
  billsAndSubscriptions(
    color: Color(0xFFF1F5F9)
  ),
  shopping(
    color: Color(0xFFFEE2E2)
  ),
  entertainment(
    color: Color(0xFFEDE9FE)
  ),
  health(
    color: Color(0xFFFFE4E6)
  ),
  education(
    color: Color(0xFFF3E8FF)
  ),
  salary(
    color: Color(0xFFE2FBE9)
  ),
  gift(
    color: Color(0xFFFCE7F3)
  ),
  investments(
    color: Color(0xFFCCFBF1)
  ),
  freelance(
    color: Color(0xFFDCFCE7)
  );

  final Color color;

  const Categories({required this.color});

}


class Transaction {
  final String id;
  final TransactionType transactionType;
  final String title;
  final double amount;
  final DateTime dateTime;
  final Categories category;
  String? note;

  Transaction({
    required this.title,
    required this.amount,
    required this.dateTime,
    required this.category,
    required this.transactionType,
    this.note,
}) : id = uuid.v4();

}