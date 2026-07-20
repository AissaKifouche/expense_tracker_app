import 'package:development/data_structures/transaction.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddTransaction extends StatefulWidget {

  final Function (String title, TransactionType transactionType, Categories category, double amount, DateTime dateTime, String? note) onTransactionAdded;

  const AddTransaction({super.key, required this.onTransactionAdded});

  @override
  State<AddTransaction> createState() => _AddTransactionState();
}

class _AddTransactionState extends State<AddTransaction> {

  //controllers of the text fields
  final _titleController = TextEditingController();
  final _transactionAmountController = TextEditingController();
  final _transactionDateController = TextEditingController();
  final _transactionNoteController = TextEditingController();

  TransactionType? _selectedType;
  Categories? _selectedCategory;
  DateTime? _selectedDateTime;


  @override
  void dispose() {
    _titleController.dispose();
    _transactionAmountController.dispose();
    _transactionDateController.dispose();
    _transactionNoteController.dispose();
    super.dispose();
  }



  Future<void> _pickDateAndTime(BuildContext context) async {
    DateTime ? pickedDateTime;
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
      _selectedDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute
      );
    });

    _transactionDateController.text = DateFormat('MMMM d, yyyy - HH:mm ').format(_selectedDateTime!);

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
            DropdownMenu<TransactionType>(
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
              label: Text("is it an income or expense"),
              enableSearch: true,
              width: double.infinity,
              expandedInsets: EdgeInsets.zero,
              onSelected: (TransactionType? value){
                setState(() {
                  _selectedType = value;
                });
              },
              dropdownMenuEntries: TransactionType.values.map( ( value ) {
                return DropdownMenuEntry<TransactionType> (
                  value : value,
                  label : value.name,
                );
              }).toList(),
            ),

            SizedBox(height: 16,),

            //to select the category
            DropdownMenu<Categories>(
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
              onSelected: (Categories? value){
                setState(() {
                  _selectedCategory =value;
                });
              },
              dropdownMenuEntries: Categories.values.map<DropdownMenuEntry<Categories>>( ( value ) {
                return DropdownMenuEntry<Categories> (
                  value : value,
                  label : value.name,
                );
              }).toList(),
            ),


            SizedBox(height: 16,),

            //to type the amount
            TextField(
              controller: _transactionAmountController,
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
              controller: _transactionDateController,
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
              controller: _transactionNoteController,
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

            SizedBox(height: 16,),


            //the cancel button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300],
                  maximumSize: Size(double.infinity, 50),
                  foregroundColor: Colors.black87,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)
                  )
              ),
              onPressed: (){
                Navigator.pop(context);
              },
              child: Center(
                child: Text(
                  "cancel",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal
                  ),
                ),
              ),
            ),

            SizedBox(height: 16,),

            //add task button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                maximumSize: Size(double.infinity, 50),
                  backgroundColor: Color(0xFF004231),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)
                  )
              ),
              onPressed: (){
                final title = _titleController.text.trim();
                final amount = double.tryParse(_transactionAmountController.text.trim());
                final note = _transactionNoteController.text.trim().isEmpty ? null : _transactionNoteController.text.trim();

                if(title.isNotEmpty &&
                  amount != null &&
                    amount > 0 &&
                    _selectedType != null &&
                    _selectedCategory != null &&
                    _selectedDateTime != null
                ) {
                  widget.onTransactionAdded(
                    title,
                    _selectedType!,
                    _selectedCategory!,
                    amount,
                    _selectedDateTime!,
                    note,
                  );

                  Navigator.pop(context);
                }
                else {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)
                      ),
                      title: Text(
                        "Missing Fields",
                      ),
                      content: Text(
                          "You should fill all the fields"
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            "OK",
                            style: TextStyle(
                                fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: Center(
                child: Text(
                  "add transaction",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal
                  ),
                ),
              ),
            ),

            SizedBox(height: 16,),


          ],
        ),
      ),
    );
  }
}
