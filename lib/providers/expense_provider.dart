import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import '../models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  List<Expense> _expenses = [];
  bool _isDarkMode = false;
  DateTime _selectedMonth = DateTime.now();

  List<Expense> get expenses => _expenses;
  bool get isDarkMode => _isDarkMode;
  DateTime get selectedMonth => _selectedMonth;

  List<Expense> get filteredExpenses => _expenses.where((e) =>
    e.date.year == _selectedMonth.year && e.date.month == _selectedMonth.month
  ).toList()..sort((a, b) => b.date.compareTo(a.date));

  double get totalExpenses => filteredExpenses.fold(0, (sum, e) => sum + e.amount);

  Map<Category, double> get expensesByCategory {
    final map = <Category, double>{};
    for (final expense in filteredExpenses) {
      map[expense.category] = (map[expense.category] ?? 0) + expense.amount;
    }
    return map;
  }

  ExpenseProvider() {
    _loadExpenses();
  }

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setSelectedMonth(DateTime month) {
    _selectedMonth = month;
    notifyListeners();
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    _saveExpenses();
    notifyListeners();
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    _saveExpenses();
    notifyListeners();
  }

  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/expenses.json');
  }

  Future<void> _loadExpenses() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        final contents = await file.readAsString();
        final List<dynamic> jsonList = json.decode(contents);
        _expenses = jsonList.map((j) => Expense.fromJson(j)).toList();
        notifyListeners();
      }
    } catch (e) {
      _expenses = [];
    }
  }

  Future<void> _saveExpenses() async {
    final file = await _localFile;
    final jsonList = _expenses.map((e) => e.toJson()).toList();
    await file.writeAsString(json.encode(jsonList));
  }

  String exportToCsv() {
    final buffer = StringBuffer();
    buffer.writeln('Date,Title,Category,Amount,Note');
    for (final e in filteredExpenses) {
      buffer.writeln('${e.date.toIso8601String().split('T')[0]},${e.title},${e.category.label},${e.amount},${e.note ?? ''}');
    }
    return buffer.toString();
  }
}
