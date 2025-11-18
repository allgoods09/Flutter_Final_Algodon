import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/expense.dart';
import '../widgets/expense_item.dart';
import '../widgets/fancy_button.dart';

class HomePage extends StatefulWidget {
  static const routeName = '/';
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Example list of expenses
  List<Expense> expenses = [
    Expense(id: '1', name: 'Groceries', amount: 1200.50, category: 'Food', date: DateTime.now().subtract(const Duration(days: 1))),
    Expense(id: '2', name: 'Taxi to office', amount: 75.00, category: 'Transport', date: DateTime.now().subtract(const Duration(days: 2))),
    Expense(id: '3', name: 'Movie night', amount: 320.00, category: 'Entertainment', date: DateTime.now().subtract(const Duration(days: 5))),
  ];

  double get total => expenses.fold(0.0, (t, e) => t + e.amount);

  void _addExpense(Expense e) {
    setState(() => expenses.insert(0, e));
  }

  void _updateExpense(Expense updated) {
    final i = expenses.indexWhere((ex) => ex.id == updated.id);
    if (i != -1) {
      setState(() => expenses[i] = updated);
    }
  }

  void _deleteExpense(String id) {
    setState(() => expenses.removeWhere((e) => e.id == id));
  }

  void _openAddPage() async {
    final result = await Navigator.of(context).pushNamed('/add');
    if (result is Expense) _addExpense(result);
  }

  void _openSettings() async {
    await Navigator.of(context).pushNamed('/settings');
    setState(() {}); // in case settings change appearance
  }

  void _onEdit(Expense expense) async {
    final result = await Navigator.of(context).pushNamed('/add', arguments: expense);
    if (result is Expense) _updateExpense(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          // Image.asset('assets/images/logo.png', height: 36, width: 36, fit: BoxFit.cover),
          const SizedBox(width: 10),
          Text('ExpenseTracker', style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
        ]),
        elevation: 8,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _openSettings,
          )
        ],
      ),

      bottomNavigationBar: BottomAppBar(
        // color: const Color.fromARGB(255, 44, 37, 37),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Text('Total:', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
              const SizedBox(width: 8),
              Text('₱${total.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              const Spacer(),
              FancyButton(label: 'Add Expense', onPressed: _openAddPage, color: const Color.fromARGB(255, 82, 60, 60)),
            ],
          ),
        ),
      ),

      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Column(
          children: [
            // Big header card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              elevation: 10,
              color: Colors.white.withOpacity(0.06),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.pie_chart, size: 36, color: Colors.white),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Monthly Overview', style: GoogleFonts.poppins(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 6),
                          Text('Keep track of your spending', style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
                      child: Text('₱${total.toStringAsFixed(2)}', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w800)),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // List header
            Row(
              children: [
                Text('Recent Expenses', style: GoogleFonts.poppins(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical:6),
                  decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(8)),
                  child: Text('${expenses.length} items', style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70))
                ),
              ],
            ),

            const SizedBox(height: 12),

            // The list area (Expanded)
            Expanded(
              child: expenses.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Image.asset('assets/images/placeholder.jpg', height: 120, width: 120),
                        const SizedBox(height: 12),
                        Text('No expenses yet', style: GoogleFonts.poppins(color: Colors.white70)),
                        const SizedBox(height: 12),
                        FancyButton(label: 'Add your first expense', onPressed: _openAddPage, color: const Color.fromARGB(255, 2, 20, 27)),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: expenses.length,
                    itemBuilder: (ctx, i) {
                      final e = expenses[i];
                      return ExpenseItem(
                        expense: e,
                        onEdit: _onEdit,
                        onDelete: _deleteExpense,
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
