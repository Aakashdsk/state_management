import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_provider/model/cart.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(builder: (context, cart, child) {
      return Scaffold(
        appBar: AppBar(title: Text('Checkout'),
        ),
        body: Center(
          child: Text("total ammount to pay Rs"+ cart.total.toString()),
        ),
      );
    },);
  }
}