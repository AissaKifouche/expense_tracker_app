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

      borderRadius: BorderRadius.circular(30),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 500),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        curve: Curves.bounceIn,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: cardBorderColor,
            width: 8,
          ),
        ),

        child: _compactLayout(),

      ),
    );
  }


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
                DateFormat("MMMM d, yyyy").format(widget.transaction.date),
                style: TextStyle(
                  fontSize: 18
                ),
              ),
            ],
          ),

          SizedBox(width: 10,),

          VerticalDivider(
            thickness: 8,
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


}
