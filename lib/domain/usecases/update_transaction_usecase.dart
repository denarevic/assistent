import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

class UpdateTransactionUseCase {
  final TransactionRepository repo;

  UpdateTransactionUseCase(this.repo);

  Future<void> call(TransactionEntity entity) {
    return repo.updateTransaction(entity);
  }
}
