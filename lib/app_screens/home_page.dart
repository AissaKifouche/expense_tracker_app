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
  late double balance = totalIncome - totalExpense;
  List<Transaction> transactions = [
    Transaction(title: "ff", amount: 12, dateTime: DateTime.now(), category: Categories.work, transactionType: TransactionType.income, note: "everfbdfbfddddffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(



      /*
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        onPressed: (){
          showModalBottomSheet(
            context: context,
            backgroundColor: Color(0xFF9FC2F0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(30))),
            builder: (context) => AddTaskSheet(onTaskAdded: _addNewTask,),
          );
        },
        backgroundColor: Color(0xFF9FC2F0),
        child: Icon(
          Icons.add,
          color: Colors.white,
          size: 50,
        ),
      ),*/

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(25)),
            ),
            builder: (context) => AddTransaction(),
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


                //last transactions title
                Text(
                  "Last Transactions",
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.black
                  ),
                ),

                SizedBox(height: 15,),

                TransactionCard(transaction: transactions[0]),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

