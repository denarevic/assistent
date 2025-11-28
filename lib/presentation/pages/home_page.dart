import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants.dart';
import '../../presentation/providers/transaction_provider.dart';
import '../widgets/transaction_list.dart';
import '../widgets/pie_chart.dart';
import 'add_transaction_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncTx = ref.watch(transactionsNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: Text(kAppTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddTransactionPage())),
        child: Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: asyncTx.when(
          data: (txs) {
            final incomes = txs.where((e) => e.type == TransactionType.income).fold(0.0, (p, n) => p + n.amount);
            final expenses = txs.where((e) => e.type == TransactionType.expense).fold(0.0, (p, n) => p + n.amount);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  elevation: 1,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Доходы', style: TextStyle(fontSize: 14)),
                          SizedBox(height: 6),
                          Text(incomes.toStringAsFixed(0) + ' ₽', style: TextStyle(fontSize: 18, color: kAccentColor)),
                        ]),
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Расходы', style: TextStyle(fontSize: 14)),
                          SizedBox(height: 6),
                          Text(expenses.toStringAsFixed(0) + ' ₽', style: TextStyle(fontSize: 18, color: Colors.redAccent)),
                        ]),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 12),
                PieChartWidget(transactions: txs),
                SizedBox(height: 12),
                Expanded(
                  child: Card(
                    child: TransactionList(
                      items: txs,
                      onDelete: (id) => ref.read(transactionsNotifierProvider.notifier).delete(id),
                    ),
                  ),
                )
              ],
            );
          },
          loading: () => Center(child: CircularProgressIndicator()),
          error: (e, s) => Center(child: Text('Ошибка загрузки')),
        ),
      ),
    );
  }
}