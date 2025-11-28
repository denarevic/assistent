import '../models/transaction_model.dart';
import '../repositories/transaction_repository.dart';

class GetTransactionsUseCase {
  final TransactionRepository repository;
  GetTransactionsUseCase(this.repository);

  Future<List<TransactionModel>> call() async {
    return await repository.getAll();
  }
}