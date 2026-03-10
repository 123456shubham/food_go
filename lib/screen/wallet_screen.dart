import 'package:flutter/material.dart';
import 'package:learn/screen/transaction_screen.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Wallet"),
      ),
      body: DefaultTabController(
          length: 2,
          child: Column(
            children: [
              TabBar(tabs: [
                Tab(text: "Transaction"),
                Tab(text: "Coming Soon"),
              ],
              ),
              Flexible(child:
              TabBarView(
                  children: [
                    TransactionScreen(),
                    Text("Coming Soon"),

              ]
              )
              )
            ]
      )
      ),
    );
  }
}
