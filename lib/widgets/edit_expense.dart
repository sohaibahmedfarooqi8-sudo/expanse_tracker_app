import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense.dart';

class EditExpense extends StatefulWidget {
  const EditExpense({
    super.key,
    required this.expense,
    required this.onUpdate,
  });

  final Expense expense;
  final void Function(Expense expense) onUpdate;

  @override
  State<EditExpense> createState() => _EditExpenseState();
}

class _EditExpenseState extends State<EditExpense> {
  late final titleController =
      TextEditingController(text: widget.expense.title);
  late final amountController =
      TextEditingController(text: widget.expense.amount.toString());
  late DateTime selectedDate = widget.expense.date;
  late Category selectedCategory = widget.expense.category;

  void updateExpense() {
    final amount = double.tryParse(amountController.text);
    if (titleController.text.trim().isEmpty || amount == null || amount <= 0) {
      return;
    }
    final updated = Expense(
      title: titleController.text,
      amount: amount,
      date: selectedDate,
      category: selectedCategory,
    );
    widget.onUpdate(updated);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            Row(
              children: [
                DropdownButton(
                  value: selectedCategory,
                  items: Category.values.map((cat) {
                    return DropdownMenuItem(
                      value: cat,
                      child: Text(cat.name),
                    );
                  }).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedCategory = val!;
                    });
                  },
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: updateExpense,
                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
