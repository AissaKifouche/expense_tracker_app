import 'package:flutter/material.dart';
import 'package:development/data_structures/transaction.dart';
import 'package:intl/intl.dart';

class TransactionCard extends StatefulWidget {

  final Transaction transaction;
  //final ValueChanged<bool> onToggleExpand;


  const TransactionCard({super.key, required this.transaction,
    //required this.onToggleExpand
  });

  @override
  State<TransactionCard> createState() => _TransactionCardState();
}

class _TransactionCardState extends State<TransactionCard> {

  bool _isExpanded = false;
  late Color cardBorderColor = widget.transaction.category.color;

  @override
  Widget build(BuildContext context) {
    return InkWell(

      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },

      onLongPress: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${widget.transaction.title} is deleted"),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
            action: SnackBarAction(
              label: "Undo",
              onPressed: (){

              },
            ),
          ),
        );
      },

      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 500),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        curve: Curves.bounceIn,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: cardBorderColor,
            width: 8,
          ),
        ),

        child: _isExpanded ?
            _expandedLayout()
            : _compactLayout(),
      ),
    );
  }


  //the compact layout of a transaction
  Widget _compactLayout (){
    return IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              Text(
                widget.transaction.title,
                style: TextStyle(
                  fontSize: 22
                ),
              ),

              SizedBox(height: 8,),

              Text(
                DateFormat("MMMM d, yyyy").format(widget.transaction.dateTime),
                style: TextStyle(
                  fontSize: 18
                ),
              ),
            ],
          ),

          SizedBox(width: 10,),

          VerticalDivider(
            thickness: 5,
            color: cardBorderColor,
            radius: BorderRadius.circular(30),
          ),

          Text(
            "\$ ${widget.transaction.amount}",
            style: TextStyle(
              color: (widget.transaction.transactionType == TransactionType.income) ?
                  Colors.green
                  : Colors.red,
              fontSize: 18
            ),
          ),

        ],
      ),
    );
  }

  //the expanded layout
  Widget _expandedLayout() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [

        //title text
        Text(
          widget.transaction.title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            letterSpacing: 2,
          ),
        ),


        //a divider
        Divider(
          height: 20,
          thickness: 3,
          color: cardBorderColor,
          radius: BorderRadius.circular(20),
        ),

        Text(
          widget.transaction.transactionType.name,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            letterSpacing: 2,
          ),
        ),

        Divider(
          height: 20,
          thickness: 3,
          color: cardBorderColor,
          radius: BorderRadius.circular(20),
        ),

        Text(
          widget.transaction.category.name,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            letterSpacing: 2,
          ),
        ),

        Divider(
          height: 20,
          thickness: 3,
          color: cardBorderColor,
          radius: BorderRadius.circular(20),
        ),
        
        Text(
          DateFormat("MMMM d, yyyy - HH:mm ").format(widget.transaction.dateTime),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            letterSpacing: 2,
          ),
        ),

        Divider(
          height: 20,
          thickness: 3,
          color: cardBorderColor,
          radius: BorderRadius.circular(20),
        ),


        //the amount in green or red
        Text(
          (widget.transaction.transactionType  == TransactionType.income) ?
              "+ \$ ${widget.transaction.amount}"
              : "- \$ ${widget.transaction.amount}",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: (widget.transaction.transactionType == TransactionType.income) ?
                Colors.green
                : Colors.red,
            fontSize: 18,
            letterSpacing: 2,
          ),
        ),

        // to show only if there is some note
        if (widget.transaction.note != null) ...[
          Divider(
            height: 20,
            thickness: 3,
            color: cardBorderColor,
            radius: BorderRadius.circular(20),
          ),

          Text(
            widget.transaction.note!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              letterSpacing: 2
            ),
          ),
        ]


      ],
    );
  }


}
