import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_provider/model/cart.dart';
import 'package:simple_provider/screen/checkout.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(builder:(context, cart, child) {
      return Scaffold(


        appBar: AppBar(
          title: Text("cart"),
        ),
        bottomNavigationBar: Container(
          height: 30,
          color: Colors.lightGreen,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                child: Row(
                  children: [
                    Text("Total"),
              Text("rs" + cart.total.toString(), textScaler:TextScaler.linear(1.5),
              ),
                  ],
                ),
              ),
              
              TextButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => CheckoutPage(),));
              }, child: Text("Checkout"))

            ],
          ),
        ),
        body: cart.count == 0 ? Center(child: Text("empty ") ,) : 
        ListView.builder(itemCount: cart.count,
        itemBuilder: (context, index) {
          
          return ListTile(
            title: Text(cart.basketItems[index].title),
            subtitle: Text(cart.basketItems[index].price.toString()),
            trailing: Icon(Icons.remove),
            onTap: (){
              cart.remove(cart.basketItems[index]);
            },
          );
        },)
      );
    }, );
  }
}