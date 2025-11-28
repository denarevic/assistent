import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/transaction_model.dart';
import '../../core/constants.dart';

class LocalStorage {
  final SharedPreferences _prefs;
  LocalStorage(this._prefs);

  Future<List<TransactionModel>> loadTransactions() async {
    final jsonString = _prefs.getString(transactionsStorageKey);
    if (jsonString == null || jsonString.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.map((e) => TransactionModel.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  Future<void> saveTransactions(List<TransactionModel> transactions) async {
    final List<Map<String, dynamic>> maps = transactions.map((t) => t.toMap()).toList();
    final jsonString = jsonEncode(maps);
    await _prefs.setString(transactionsStorageKey, jsonString);
  }
}