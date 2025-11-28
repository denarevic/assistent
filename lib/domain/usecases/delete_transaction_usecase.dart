import '../repositories/transaction_repository.dart';

class DeleteTransactionUseCase {
  final TransactionRepository repo;

  DeleteTransactionUseCase(this.repo);

  Future<void> call(int id) {
    return repo.deleteTransaction(id);
  }
}
