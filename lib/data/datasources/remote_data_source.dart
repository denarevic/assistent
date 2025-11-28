import 'package:dio/dio.dart';
import '../models/transaction_model.dart';
import '../../core/network/endpoints.dart';

class RemoteDataSource {
  final Dio dio;

  RemoteDataSource(this.dio);

  Future<List<TransactionModel>> fetchTransactions() async {
    final response = await dio.get(Endpoints.transactions);

    final list = (response.data as List)
        .map((json) => TransactionModel.fromJson(json))
        .toList();

    return list;
  }

  Future<void> addTransaction(TransactionModel model) async {
    await dio.post(Endpoints.transactions, data: model.toJson());
  }

  Future<void> deleteTransaction(int id) async {
    await dio.delete("${Endpoints.transactions}/$id");
  }

  Future<void> updateTransaction(TransactionModel model) async {
    await dio.put("${Endpoints.transactions}/${model.id}",
        data: model.toJson());
  }
}
