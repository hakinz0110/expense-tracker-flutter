import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/expense_provider.dart';

class ExpenseChart extends StatelessWidget {
  const ExpenseChart({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final data = provider.expensesByCategory;
    final total = provider.totalExpenses;

    if (data.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 180,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 30,
                sections: data.entries.map((e) => PieChartSectionData(
                  value: e.value,
                  color: e.key.color,
                  radius: 25,
                  showTitle: false,
                )).toList(),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: data.entries.map((e) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 12, height: 12, decoration: BoxDecoration(color: e.key.color, borderRadius: BorderRadius.circular(3))),
                  const SizedBox(width: 4),
                  Text('${e.key.label} ${(e.value / total * 100).toStringAsFixed(0)}%', style: const TextStyle(fontSize: 12)),
                ],
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
