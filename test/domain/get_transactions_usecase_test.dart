import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_finance_app/domain/entities/transaction_entity.dart';
import 'package:my_finance_app/domain/repositories/transaction_repository.dart';
import 'package:my_finance_app/domain/usecases/get_transactions_usecase.dart';

class MockRepository extends Mock implements TransactionRepository {}

void main() {
  late GetTransactionsUseCase useCase;
  late MockRepository repo;

  setUp(() {
    repo = MockRepository();
    useCase = GetTransactionsUseCase(repo);
  });

  test('should return list of transactions from repository', () async {
    final transactions = [
      TransactionEntity(id: 1, title: 'Test', amount: 100, date: DateTime.now(), category: 'General', isIncome: true)
    ];

    when(() => repo.getTransactions()).thenAnswer((_) async => transactions);

    final result = await useCase();

    expect(result, transactions);
    verify(() => repo.getTransactions()).called(1);
  });
}
