import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/usecases/get_transactions_usecase.dart';
import '../../domain/usecases/add_transaction_usecase.dart';
import '../../domain/usecases/delete_transaction_usecase.dart';
import '../../domain/usecases/update_transaction_usecase.dart';

class TransactionsNotifier
    extends AsyncNotifier<List<TransactionEntity>> {
  late GetTransactionsUseCase _get;
  late AddTransactionUseCase _add;
  late DeleteTransactionUseCase _delete;
  late UpdateTransactionUseCase _update;

  @override
  Future<List<TransactionEntity>> build() async {
    _get = ref.read(getTransactionsUseCaseProvider);
    _add = ref.read(addTransactionUseCaseProvider);
    _delete = ref.read(deleteTransactionUseCaseProvider);
    _update = ref.read(updateTransactionUseCaseProvider);

    return _get();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _get());
  }

  Future<void> add(TransactionEntity e) async {
    await _add(e);
    await refresh();
  }

  Future<void> remove(int id) async {
    await _delete(id);
    await refresh();
  }

  Future<void> update(TransactionEntity e) async {
    await _update(e);
    await refresh();
  }
}

final transactionsProvider =
    AsyncNotifierProvider<TransactionsNotifier, List<TransactionEntity>>(
        TransactionsNotifier.new);
