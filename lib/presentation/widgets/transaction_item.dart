import 'package:flutter/material.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../core/utils/formatters.dart';

class TransactionItem extends StatelessWidget {
  final TransactionEntity entity;

  const TransactionItem(this.entity, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(
          entity.isIncome ? Icons.arrow_upward : Icons.arrow_downward,
          color: entity.isIncome ? Colors.green : Colors.red,
        ),
        title: Text(entity.title),
        subtitle: Text(Formatters.date(entity.date)),
        trailing: Text(
          (entity.isIncome ? "+" : "-") +
              Formatters.money(entity.amount),
          style: TextStyle(
            color: entity.isIncome ? Colors.green : Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
