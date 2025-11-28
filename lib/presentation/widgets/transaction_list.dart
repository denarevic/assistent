import 'package:flutter/material.dart';
import '../../domain/models/transaction_model.dart';
import '../../core/utils.dart';

typedef OnDelete = void Function(String id);

class TransactionList extends StatelessWidget {
  final List<TransactionModel> items;
  final OnDelete onDelete;
  const TransactionList({super.key, required this.items, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(child: Text('Транзакций пока нет'));
    }
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => Divider(height: 1),
      itemBuilder: (ctx, i) {
        final t = items[i];
        final isIncome = t.type == TransactionType.income;
        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: CircleAvatar(
            backgroundColor: isIncome ? kAccentColor : Colors.redAccent,
            child: Icon(isIncome ? Icons.arrow_upward : Icons.arrow_downward, color: Colors.white),
          ),
          title: Text(t.title),
          subtitle: Text(formatDate(t.date) + ' • ' + t.category),
          trailing: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text((isIncome ? '+ ' : '- ') + formatCurrency(t.amount)),
              SizedBox(height: 6),
              GestureDetector(
                onTap: () => onDelete(t.id),
                child: Icon(Icons.delete, size: 18, color: Colors.grey),
              )
            ],
          ),
        );
      },
    );
  }
}