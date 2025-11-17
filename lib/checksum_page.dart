import 'package:flutter/material.dart';
import 'BankTransferPage.dart';
import 'DebitCardPage.dart';

class CheckoutPage extends StatelessWidget {
  final double totalPrice;

  const CheckoutPage({Key? key, required this.totalPrice}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Text(
              'Total Price: \$${totalPrice.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 20),
            ),
          ),
          SizedBox(height: 20),
          PaymentOptionCard(
            icon: Icons.account_balance,
            label: 'Bank Transfer',
            onTap: () {
              // Navigator.push(
              //   context,
              //  // MaterialPageRoute(builder: (context) => BankTransferPage(totalPrice: totalPrice)),
              // );
            },
            totalPrice: totalPrice, onPressed: () {  },
          ),
          PaymentOptionCard(
            icon: Icons.credit_card,
            label: 'Debit Card',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DebitCardPage( totalPrice)),
              );
            },
            totalPrice: totalPrice, onTap: () {  },
          ),
        ],
      ),
    );
  }
}

class PaymentOptionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final double totalPrice;

  const PaymentOptionCard({
    Key? key,
    required this.icon,
    required this.label,
    required this.onTap,
    required this.totalPrice, required Null Function() onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Icon(
                icon,
                size: 40,
              ),
              SizedBox(width: 20),
              Text(
                label,
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
