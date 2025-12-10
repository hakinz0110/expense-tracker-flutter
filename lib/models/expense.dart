import 'package:flutter/material.dart';

enum Category {
  food(Icons.restaurant, Color(0xFFFF6B6B), 'Food'),
  transport(Icons.directions_car, Color(0xFF4ECDC4), 'Transport'),
  shopping(Icons.shopping_bag, Color(0xFFFFE66D), 'Shopping'),
  entertainment(Icons.movie, Color(0xFF95E1D3), 'Entertainment'),
  bills(Icons.receipt_long, Color(0xFFF38181), 'Bills'),
  health(Icons.medical_services, Color(0xFFAA96DA), 'Health'),
  other(Icons.more_horiz, Color(0xFF9B9B9B), 'Other');

  final IconData icon;
  final Color color;
  final String label;
  const Category(this.icon, this.color, this.label);
}

class Expense {
  final String id;
  final String title;
  final double amount;
  final Category category;
  final DateTime date;
  final String? note;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.note,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'amount': amount,
    'category': category.index,
    'date': date.toIso8601String(),
    'note': note,
  };

  factory Expense.fromJson(Map<String, dynamic> json) => Expense(
    id: json['id'],
    title: json['title'],
    amount: json['amount'].toDouble(),
    category: Category.values[json['category']],
    date: DateTime.parse(json['date']),
    note: json['note'],
  );
}
