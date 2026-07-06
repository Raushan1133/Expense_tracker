import 'package:expenses_tracker/model/expense.dart';
import 'package:expenses_tracker/widgets/chart/chart.dart';
import 'package:expenses_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expenses_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget{
  const Expenses({super.key});

  @override
  State<Expenses> createState(){
    return _ExpensesState();
  }

}

class _ExpensesState extends State<Expenses> {
  final List<Expense> _registeredExpenses = [
    Expense(amount: 67.00, title: 'Veg thali', date: DateTime.now(), category: Category.food),
    Expense(amount: 60.00, title: 'Auto', date: DateTime.now(), category: Category.travel),
  ];

  void _openAddExpenseOverlay(){
    showModalBottomSheet(context: context, builder: (ctx) => NewExpense(onAddExpense:_addExpenses),isScrollControlled: true);
  }

  void _addExpenses(Expense expense){
    setState(() {
      _registeredExpenses.add(expense);
    });
  }

  void _removeExpense(Expense expense){
    final expenseIndex = _registeredExpenses.indexOf(expense);
     setState(() {
      _registeredExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: Duration(seconds: 3),
      content: Text('Expense deleted.'),
      action: SnackBarAction(label: 'Undo', onPressed: (){
        setState(() {
          _registeredExpenses.insert(expenseIndex,expense);
        });
      }),
      ));
  }

  @override
  Widget build(context){
    Widget MainContent = Center(
      child: Text('No Expenses found, Start adding some!'),
    );

    if(_registeredExpenses.isNotEmpty){
      MainContent = ExpensesList(expenses: _registeredExpenses,onRemoveExpense: _removeExpense,);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Expense Tracker'),
        actions: [IconButton(onPressed: _openAddExpenseOverlay, icon: Icon(Icons.add)
        )
        ],
      ),
      body: (
        Column(
        children: [
          Chart(expenses: _registeredExpenses),
          Expanded(child: MainContent),
        ],
      )),
    );
  }
}