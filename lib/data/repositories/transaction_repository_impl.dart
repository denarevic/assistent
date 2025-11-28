import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/remote_data_source.dart';
import '../datasources/local_data_source.dart';
import '../models/transaction_model.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final RemoteDataSource remote;
  final LocalDataSource local;

  TransactionRepositoryImpl({
    required this.remote,
    required this.local,
  });

  @override
  Future<List<TransactionEntity>> getTransactions() async {
    try {
      // Получаем с API
      final remoteList = await remote.fetchTransactions();

      // Сохраняем в локальную БД
      await local.saveTransactions(remoteList);

      return remoteList.map((m) => m.toEntity()).toList();
    } catch (_) {
      // Если нет интернета — читаем с БД
      final localList = await local.getTransactions();
      return localList.map((m) => m.toEntity()).toList();
    }
  }

  @override
  Future<void> addTransaction(TransactionEntity entity) async {
    final model = TransactionModel.fromEntity(entity);

    try {
      await remote.addTransaction(model);
    } catch (_) {
      // При оффлайне сохраним локально, и синхронизируем после
    }

    await local.addTransaction(model);
  }

  @override
  Future<void> deleteTransaction(int id) async {
    try {
      await remote.deleteTransaction(id);
    } catch (_) {}

    await local.deleteTransaction(id);
  }

  @override
  Future<void> updateTransaction(TransactionEntity entity) async {
    final model = TransactionModel.fromEntity(entity);

    try {
      await remote.updateTransaction(model);
    } catch (_) {}

    await local.updateTransaction(model);
  }
}
