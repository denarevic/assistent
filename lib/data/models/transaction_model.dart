import 'package:isar/isar.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/transaction_entity.dart';

part 'transaction_model.g.dart';

@JsonSerializable()
@collection
class TransactionModel {
  Id id = Isar.autoIncrement;

  late String title;
  late double amount;
  late DateTime date;
  late String category;
  late bool isIncome;

  TransactionModel();

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionModelToJson(this);

  TransactionEntity toEntity() => TransactionEntity(
        id: id,
        title: title,
        amount: amount,
        date: date,
        category: category,
        isIncome: isIncome,
      );

  static TransactionModel fromEntity(TransactionEntity e) {
    final model = TransactionModel();
    model.id = e.id;
    model.title = e.title;
    model.amount = e.amount;
    model.date = e.date;
    model.category = e.category;
    model.isIncome = e.isIncome;
    return model;
  }
}
