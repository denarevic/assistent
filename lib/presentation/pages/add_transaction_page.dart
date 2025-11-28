import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/transaction_model.dart';
import '../../presentation/providers/transaction_provider.dart';

class AddTransactionPage extends ConsumerStatefulWidget {
  const AddTransactionPage({super.key});

  @override
  ConsumerState<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends ConsumerState<AddTransactionPage> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  double _amount = 0;
  TransactionType _type = TransactionType.expense;
  String _category = 'Другое';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Добавить транзакцию')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Название'),
                onSaved: (v) => _title = v?.trim() ?? '',
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Введите название' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Сумма'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                onSaved: (v) => _amount = double.tryParse(v?.replaceAll(',', '.') ?? '0') ?? 0,
                validator: (v) {
                  final val = double.tryParse(v?.replaceAll(',', '.') ?? '');
                  if (val == null || val <= 0) return 'Введите корректную сумму';
                  return null;
                },
              ),
              DropdownButtonFormField<TransactionType>(
                value: _type,
                items: [
                  DropdownMenuItem(value: TransactionType.expense, child: Text('Расход')),
                  DropdownMenuItem(value: TransactionType.income, child: Text('Доход')),
                ],
                onChanged: (v) => setState(() => _type = v ?? TransactionType.expense),
                decoration: InputDecoration(labelText: 'Тип'),
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Категория'),
                onSaved: (v) => _category = v?.trim().isEmpty ?? true ? 'Другое' : v!.trim(),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final f = _formKey.currentState!;
                  if (!f.validate()) return;
                  f.save();
                  final t = TransactionModel(
                    title: _title,
                    amount: _amount,
                    type: _type,
                    date: DateTime.now(),
                    category: _category,
                  );
                  await ref.read(transactionsNotifierProvider.notifier).add(t);
                  Navigator.of(context).pop();
                },
                child: Text('Добавить'),
              )
            ],
          ),
        ),
      ),
    );
  }
}