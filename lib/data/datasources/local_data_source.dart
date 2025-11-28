import 'package:isar/isar.dart';
import '../models/transaction_model.dart';
import 'package:path_provider/path_provider.dart';

class LocalDataSource {
  static Isar? _isar;

  Future<Isar> get isar async {
    if (_isar != null) return _isar!;
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [TransactionModelSchema],
      directory: dir.path,
    );
    return _isar!;
  }

  Future<List<TransactionModel>> getTransactions() async {
    final db = await isar;
    return await db.transactionModels.where().sortByDateDesc().findAll();
  }

  Future<void> saveTransactions(List<TransactionModel> list) async {
    final db = await isar;
    await db.writeTxn(() async {
      await db.transactionModels.putAll(list);
    });
  }

  Future<void> addTransaction(TransactionModel model) async {
    final db = await isar;
    await db.writeTxn(() async {
      await db.transactionModels.put(model);
    });
  }

  Future<void> deleteTransaction(int id) async {
    final db = await isar;
    await db.writeTxn(() async {
      await db.transactionModels.delete(id);
    });
  }

  Future<void> updateTransaction(TransactionModel model) async {
    final db = await isar;
    await db.writeTxn(() async {
      await db.transactionModels.put(model);
    });
  }
}
