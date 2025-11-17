// import 'package:flutter/material.dart';
// import 'package:gabshop_app/BankTransferPage.dart';
// import 'package:gabshop_app/DebitCardPage.dart';
//
// class PaymentMethodSelection extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Select Payment Method'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton.icon(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => BankTransferPage()),
//                 );
//               },
//               icon: Icon(Icons.account_balance),
//               label: Text('Bank Transfer'),
//             ),
//             ElevatedButton.icon(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => DebitCardPage(totalprice: 0.0)),
//                 );
//               },
//               icon: Icon(Icons.credit_card),
//               label: Text('Debit Card'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
