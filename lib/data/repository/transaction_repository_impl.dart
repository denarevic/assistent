import 'dart:async';
import '../../domain/models/transaction_model.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../local/storage.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final LocalStorage storage;
  List<TransactionModel> _cache = [];

  TransactionRepositoryImpl({required this.storage});

  Future<void> _simulateDelay() async {
    await Future.delayed(Duration(milliseconds: 350));
  }

  @override
  Future<List<TransactionModel>> getAll() async {
    if (_cache.isEmpty) {
      _cache = await storage.loadTransactions();
      if (_cache.isEmpty) {
        _cache = _initialMock();
        await storage.saveTransactions(_cache);
      }
    }
    await _simulateDelay();
    return List.unmodifiable(_cache);
  }

  @override
  Future<void> add(TransactionModel t) async {
    _cache.insert(0, t);
    await storage.saveTransactions(_cache);
    await _simulateDelay();
  }

  @override
  Future<void> delete(String id) async {
    _cache.removeWhere((e) => e.id == id);
    await storage.saveTransactions(_cache);
    await _simulateDelay();
  }

  @override
  Future<void> clearAll() async {
    _cache.clear();
    await storage.saveTransactions(_cache);
    await _simulateDelay();
  }

  List<TransactionModel> _initialMock() {
    final now = DateTime.now();
    return [
      TransactionModel(title: 'Зарплата', amount: 85000, type: TransactionType.income, date: now.subtract(Duration(days: 3)), category: 'Доход'),
      TransactionModel(title: 'Продукты', amount: 2345.5, type: TransactionType.expense, date: now.subtract(Duration(days: 2)), category: 'Еда'),
      TransactionModel(title: 'Такси', amount: 420, type: TransactionType.expense, date: now.subtract(Duration(days: 1)), category: 'Транспорт'),
      TransactionModel(title: 'Фриланс', amount: 12000, type: TransactionType.income, date: now.subtract(Duration(days: 5)), category: 'Доход'),
    ];
  }
}