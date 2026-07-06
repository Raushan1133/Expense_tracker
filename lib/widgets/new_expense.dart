import 'package:flutter/material.dart';
import 'package:expenses_tracker/model/expense.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key,required this.onAddExpense});

  final Function onAddExpense;
  @override
  State<NewExpense> createState() {
    return _NewExpense();
  }
}

class _NewExpense extends State<NewExpense> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime ? selectedDate;
  var _selectedCategory = Category.leisure;

  void _presentDatePicker() async{
    final now = DateTime.now();
    final firstDate = DateTime(now.year-1,now.month, now.day);
  
    final pickedDate = await showDatePicker(context: context, firstDate: firstDate, lastDate: now);
    setState(() {
      selectedDate = pickedDate;
    });
  }

  void _submitExpenseData(){
    final enteredAmount = double.tryParse(_amountController.text);
    bool isInvalidAmount = enteredAmount == null || enteredAmount <= 0;
    if(_titleController.text.trim().isEmpty ||  isInvalidAmount == true || selectedDate == null){
      showDialog(context: context, builder: (ctx)=> AlertDialog(
        title:const Text("Invalid Input"),
        content: Text('Missing or incorrect values.'),
        actions: [
          TextButton(onPressed: (){Navigator.pop(ctx);}, child: Text('Okay'))
        ],
      )
      );
      return;
    }

    widget.onAddExpense(
      Expense(amount: enteredAmount!, title: _titleController.text, date: selectedDate!, category: _selectedCategory));
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16,48,16,16),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            maxLength: 50,
            decoration: const InputDecoration(label: Text('Title')),
          ),
          
             Row(
              children: [
                Expanded(child: TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,

                  decoration: const InputDecoration(
                    label: Text('Amount'),
                    prefix: Text('₹'),
                  ),
                ),),
                SizedBox(width: 16),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text( selectedDate == null ? 'No Selected Date' : formatter.format(selectedDate!)),
                      IconButton(
                        onPressed:_presentDatePicker,
                        icon: const Icon(Icons.calendar_month),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          SizedBox(height: 16,),
          Row(
            children: [
              DropdownButton(
                value: _selectedCategory,
                items:Category.values.map((category){
                 return DropdownMenuItem(value: category,child: Text(category.name.toUpperCase()),);
                }).toList(),

               onChanged: (value){
                if(value == null)return;
                setState(() {
                  _selectedCategory = value;
                });
               }),
               Spacer(),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: _submitExpenseData,
                child: Text('Save'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
