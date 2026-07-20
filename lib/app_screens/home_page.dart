import 'package:development/data_structures/transaction.dart';
import 'package:development/widgets/add_transaction.dart';
import 'package:development/widgets/transaction_card.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String username = "Aissa";
  double totalIncome = 0;
  double totalExpense = 0;
  double get balance => totalIncome - totalExpense;
  final List<Transaction> _allTransactions = [];

  void _addNewTransaction(String title, TransactionType transactionType, Categories category, double amount, DateTime dateTime, String? note){
    setState(() {
      Transaction transaction = Transaction(
        title: title,
        transactionType: transactionType,
        category: category,
        amount: amount,
        dateTime: dateTime,
        note: note,
      );
      _allTransactions.add(transaction);
      if (transaction.transactionType == TransactionType.income) {
        totalIncome += transaction.amount;
      } else {
        totalExpense += transaction.amount;
      }

    });
  }

  @override
  void initState() {

    super.initState();
  }

  void _deleteTransaction() {

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(



      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(25)),
            ),
            builder: (context) => AddTransaction(onTransactionAdded: _addNewTransaction,),
          );
        },
        backgroundColor: Color(0xFF004231),
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      
      
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Hello, $username",
          style: TextStyle(
            color: Colors.black,
            fontSize: 32,
          ),
        ),
      ),
      
      
      
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //the balance card
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Color(0xFF004231),
                      borderRadius: BorderRadius.circular(20)
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 11,),
                      Text(
                        "\$ $balance",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                        ),
                      ),

                      SizedBox(height: 8,),

                      Text(
                        "Current Balance",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24
                        ),
                      ),

                      SizedBox(height: 11,)
                    ],
                  )
                ),

                SizedBox(height: 30,),

                //the row for income and expenses cards
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    //the income card
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: Color(0xFF30DE5B),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            "\$$totalIncome",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                            ),
                          ),
                        ),
                      ),
                    ),
                    
                    SizedBox(width: 20,),
                    
                    //the expenses card
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: Color(0xFFEC1A1A),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            "\$$totalExpense",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),

                SizedBox(height: 40,),


                if (_allTransactions.isEmpty) ... [
                  Center(
                    child: Text(
                      "There is no last transaction, tap the + button to add some",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black
                      ),
                    ),
                  )
                ]

                else ...[
                  //last transactions title
                  Text(
                    "Last Transactions",
                    style: TextStyle(
                        fontSize: 32,
                        color: Colors.black
                    ),
                  ),

                  SizedBox(height: 16,),

                  
                  ..._allTransactions.map((item) => TransactionCard(transaction: item)),
                ]
                



              ],
            ),
          ),
        ),
      ),
    );
  }
}

