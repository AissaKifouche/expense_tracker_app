import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddTransaction extends StatefulWidget {
  const AddTransaction({super.key});

  @override
  State<AddTransaction> createState() => _AddTransactionState();
}

class _AddTransactionState extends State<AddTransaction> {

  //controllers of the text fields
  final _titleController = TextEditingController();
  final _transactionType = TextEditingController();
  final _transactionCategory = TextEditingController();
  final _transactionAmount = TextEditingController();
  final _transactionDate = TextEditingController();
  final _transactionNote = TextEditingController();

  List<String> categories = ["foodAndDrinks", "work", "transport", "carExpenses", "billsAndSubscriptions", "shopping", "entertainment", "health", "education", "salary", "gift", "investments", "freelance"];
  List<String> transactionTypes = ["income", "expense"];


  @override
  void dispose() {
    _titleController.dispose();
    _transactionType.dispose();
    _transactionCategory.dispose();
    _transactionAmount.dispose();
    _transactionDate.dispose();
    _transactionNote.dispose();
    super.dispose();
  }



  Future<void> _pickDateAndTime(BuildContext context) async {
    DateTime ? _pickedDateTime;
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Color(0xFF004481),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      }
    );

    if ((pickedDate == null) || (! context.mounted)) return;

    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.blueAccent,
              onPrimary: Colors.white,
              onSurface: Colors.black
            ),
          ),
          child: child!,
        );
      }
    );

    if (pickedTime == null) return;

    setState(() {
      _pickedDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute
      );
    });

    _transactionDate.text = DateFormat('MMMM d, yyyy - h:mm a').format(_pickedDateTime!);

  }



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(30),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Add a Transaction",
              textAlign: TextAlign.start,
              style: TextStyle(
                color: Colors.black,
                letterSpacing: 1.5,
                fontSize: 28
              ),
            ),

            SizedBox(height: 16,),
      
            //a text field to type in the title of a transaction
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: "Title of the transaction",
                labelStyle: TextStyle(
                  color: Colors.black
                ),
                floatingLabelStyle: TextStyle(color: Colors.grey),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                      color: Color(0xFF004231)
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.greenAccent
                  ),
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),


            SizedBox(height: 16,),

            //to select income or expense
            DropdownMenu<String>(
              inputDecorationTheme: InputDecorationTheme(
                  labelStyle: TextStyle(color: Colors.black),
                  floatingLabelStyle: TextStyle(color: Colors.grey),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                        color: Color(0xFF004231)
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.greenAccent
                      ),
                      borderRadius: BorderRadius.circular(16)
                  )
              ),
              label: Text("choose a category"),
              enableSearch: true,
              width: double.infinity,
              controller: _transactionType,
              dropdownMenuEntries: transactionTypes.map<DropdownMenuEntry<String>>( (String value ) {
                return DropdownMenuEntry<String> (
                  value : value,
                  label : value,
                );
              }).toList(),
            ),

            SizedBox(height: 16,),

            //to select the category
            DropdownMenu<String>(
              inputDecorationTheme: InputDecorationTheme(
                labelStyle: TextStyle(color: Colors.black),
                floatingLabelStyle: TextStyle(color: Colors.grey),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                        color: Color(0xFF004231)
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.greenAccent
                      ),
                    borderRadius: BorderRadius.circular(16)
                  )
              ),
              label: Text("choose a category"),
              enableSearch: true,
              width: double.infinity,
              controller: _transactionCategory,
              dropdownMenuEntries: categories.map<DropdownMenuEntry<String>>( (String value ) {
                return DropdownMenuEntry<String> (
                  value : value,
                  label : value,
                );
              }).toList(),
            ),


            SizedBox(height: 16,),

            //to type the amount
            TextField(
              controller: _transactionAmount,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                  labelText: "Type the amount",
                  labelStyle: TextStyle(
                      color: Colors.black
                  ),
                  floatingLabelStyle: TextStyle(color: Colors.grey),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                        color: Color(0xFF004231)
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.greenAccent
                      ),
                      borderRadius: BorderRadius.circular(16)
                  )
              ),
            ),

            SizedBox(height: 16,),

            //to type date and time
            TextField(
              controller: _transactionDate,
              readOnly: true,
              onTap:() => _pickDateAndTime(context),
              decoration: InputDecoration(
                  labelText: "enter date and time",
                  labelStyle: TextStyle(
                      color: Colors.black
                  ),
                  floatingLabelStyle: TextStyle(color: Colors.grey),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                        color: Color(0xFF004231)
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.greenAccent
                      ),
                      borderRadius: BorderRadius.circular(16)
                  )
              ),
            ),


            SizedBox(height: 16,),


            //the notes field
            TextField(
              controller: _transactionNote,
              decoration: InputDecoration(
                labelText: "Notes (optional)",
                labelStyle: TextStyle(color: Colors.black),
                floatingLabelStyle: TextStyle(color: Colors.grey),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: Color(0xFF004231)
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.greenAccent
                  ),
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),


            //a row for the buttons add and cancel

      
          ],
        ),
      ),
    );
  }
}
