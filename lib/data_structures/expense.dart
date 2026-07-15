import 'package:uuid/uuid.dart';

const uuid = Uuid();
enum TransactionType {
  income,
  expense
}

enum Categories {
  foodAndDrinks,
  work,
  transport,
  carExpenses,
  billsAndSubscriptions,
  shopping,
  entertainment,
  health,
  education,
  salary,
  gift,
  investments,
  freelance,
}


class Expense {
  final String id;
  final TransactionType transactionType;
  final String title;
  final double amount;
  final DateTime date;
  final Categories category;
  String? note;

  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    required this.transactionType,
    this.note,
}) : id = uuid.v4();

}