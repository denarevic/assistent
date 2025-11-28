import '../models/transaction_model.dart';
import '../repositories/transaction_repository.dart';

class AddTransactionUseCase {
  final TransactionRepository repository;
  AddTransactionUseCase(this.repository);

  Future<void> call(TransactionModel t) async {
    await repository.add(t);
  }
}