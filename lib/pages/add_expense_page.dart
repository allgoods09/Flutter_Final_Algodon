import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/expense.dart';
import 'package:uuid/uuid.dart';

class AddExpensePage extends StatefulWidget {
  static const routeName = '/add';
  const AddExpensePage({Key? key}) : super(key: key);

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final _formKey = GlobalKey<FormState>();
  final _uuid = const Uuid();

  String? _id;
  String _name = '';
  double _amount = 0.0;
  String _category = 'Food';
  DateTime _date = DateTime.now();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // If an Expense is provided via arguments, we are editing
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is Expense && _id == null) {
      _id = arg.id;
      _name = arg.name;
      _amount = arg.amount;
      _category = arg.category;
      _date = arg.date;
    }
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final expense = Expense(
      id: _id ?? _uuid.v4(),
      name: _name,
      amount: _amount,
      category: _category,
      date: _date,
    );

    // Pop and return result
    Navigator.of(context).pop(expense);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = _id != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Expense' : 'Add Expense', style: GoogleFonts.poppins()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Name'),
                onSaved: (v) => _name = v ?? '',
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _amount == 0.0 ? '' : _amount.toString(),
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
                onSaved: (v) => _amount = double.tryParse(v ?? '') ?? 0.0,
                validator: (v) => (v == null || double.tryParse(v) == null) ? 'Enter valid amount' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _category,
                items: ['Bills','Utilities','Food','Transport','Entertainment','Other']
                  .map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (v) => setState(()=> _category = v ?? 'Food'),
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text('Date: ${_date.toLocal().toIso8601String().substring(0,10)}'),
                  ),
                  TextButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_month),
                    label: const Text('Pick Date'),
                  )
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(child: ElevatedButton(onPressed: _save, child: Text(isEditing ? 'Update' : 'Add'))),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
