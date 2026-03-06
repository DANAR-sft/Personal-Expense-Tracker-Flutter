import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import '../models/transaction.dart';

class ExpenseProvider with ChangeNotifier {
  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  late Box<Transaction> _transactionBox;
  List<Transaction> _transactions = [];

  List<Transaction> get transactions => _transactions;

  double get totalExpense {
    return _transactions.fold(0, (sum, item) => sum + item.amount);
  }

  Future<void> init() async {
    _transactionBox = await Hive.openBox<Transaction>('transactions');
    _transactions = _transactionBox.values.toList();
    // Sort transactions by date descending (newest first)
    _transactions.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  Future<void> addTransaction(Transaction transaction) async {
    await _transactionBox.put(transaction.id, transaction);
    _transactions.insert(0, transaction); // Insert at the top

    // Animate item insertion at index 0
    listKey.currentState?.insertItem(
      0,
      duration: const Duration(milliseconds: 200),
    );
    // Sort transactions by date descending (newest first)

    notifyListeners();
  }

  Future<void> deleteTransaction(String id) async {
    final index = _transactions.indexWhere((t) => t.id == id);
    if (index == -1) return;

    await _transactionBox.delete(id);
    _transactions.removeAt(index);

    listKey.currentState?.removeItem(
      index,
      (context, animation) => const SizedBox.shrink(),
      duration: Duration.zero,
    );

    notifyListeners();
  }
}
