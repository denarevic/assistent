import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/transaction_model.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../../domain/usecases/get_transactions_usecase.dart';
import '../../domain/usecases/add_transaction_usecase.dart';

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  throw UnimplementedError();
});

final getTransactionsUseCaseProvider = Provider((ref) {
  final repo = ref.watch(transactionRepositoryProvider);
  return GetTransactionsUseCase(repo);
});

final addTransactionUseCaseProvider = Provider((ref) {
  final repo = ref.watch(transactionRepositoryProvider);
  return AddTransactionUseCase(repo);
});

class TransactionsNotifier extends AsyncNotifier<List<TransactionModel>> {
  @override
  Future<List<TransactionModel>> build() async {
    final getUseCase = ref.read(getTransactionsUseCaseProvider);
    final list = await getUseCase();
    return list;
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final getUseCase = ref.read(getTransactionsUseCaseProvider);
      return await getUseCase();
    });
  }

  Future<void> add(TransactionModel t) async {
    final addUseCase = ref.read(addTransactionUseCaseProvider);
    await addUseCase.call(t);
    state = await AsyncValue.guard(() async {
      final getUseCase = ref.read(getTransactionsUseCaseProvider);
      return await getUseCase();
    });
  }

  Future<void> delete(String id) async {
    final repo = ref.read(transactionRepositoryProvider);
    await repo.delete(id);
    state = await AsyncValue.guard(() async {
      final getUseCase = ref.read(getTransactionsUseCaseProvider);
      return await getUseCase();
    });
  }
}

final transactionsNotifierProvider = AsyncNotifierProvider<TransactionsNotifier, List<TransactionModel>>(() {
  return TransactionsNotifier();
});