import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'package:google_fonts/google_fonts.dart';

class ExpenseItem extends StatelessWidget {
  final Expense expense;
  final void Function(Expense) onEdit;
  final void Function(String) onDelete;

  const ExpenseItem({
    Key? key,
    required this.expense,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  Color _categoryColor(String cat) {
    switch (cat.toLowerCase()) {
      case 'food':
        return Colors.orange;
      case 'transport':
        return Colors.blue;
      case 'entertainment':
        return Colors.purple;
      case 'bills':
        return Colors.teal;
      case 'utilities':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final amountText = '\₱${expense.amount.toStringAsFixed(2)}'; // default currency shown; can be improved to read settings
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Leading colored bar
            Container(
              width: 6,
              height: 56,
              decoration: BoxDecoration(
                color: _categoryColor(expense.category),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(width: 12),

            // Main info: name + category + date (expanded)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.name,
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: _categoryColor(expense.category).withOpacity(0.14),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          expense.category,
                          style: GoogleFonts.poppins(fontSize: 12, color: _categoryColor(expense.category)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${expense.date.toLocal().toIso8601String().substring(0, 10)}',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Amount + actions
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(amountText, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.green[700])),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blueAccent),
                      onPressed: () => onEdit(expense),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => onDelete(expense.id),
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
