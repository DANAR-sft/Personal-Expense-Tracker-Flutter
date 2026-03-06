import 'package:hive_ce/hive.dart';

part 'transaction.g.dart';

@HiveType(typeId: 0)
class Transaction {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final double amount;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final DateTime date;

  Transaction({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
  });
}
