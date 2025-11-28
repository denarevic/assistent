import '../models/transaction_model.dart';

abstract class TransactionRepository {
  Future<List<TransactionModel>> getAll();
  Future<void> add(TransactionModel t);
  Future<void> delete(String id);
  Future<void> clearAll();
}