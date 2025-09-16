import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_provider/model/cart.dart';
import 'package:simple_provider/model/product.dart';
import 'package:simple_provider/screen/cart_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Product> products = [
    Product(title: "apple", price: 20),
    Product(title: "banana", price: 30),
    Product(title: "mango", price: 40),
    Product(title: "pineapple", price: 50),
    Product(title: "orange", price: 60),
    Product(title: "grapes", price: 71),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer <Cart> (
      builder: (context, cart, child) {
       return  Padding(
         padding: const EdgeInsets.all(8.0),
         child: Scaffold(
          appBar: AppBar(
          title: Text("Let's Shop"),
            actions: <Widget>[
            Row(
              children: <Widget>[
                  IconButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => CartPage()));
                    },
                    icon: Icon(Icons.shopping_cart)),
                    
                Text(cart.count.toString())
                ],
            )
            ],
          ),
               body: ListView.builder(itemCount: products.length,
                    itemBuilder: (context, index) {
         return ListTile(
          title: Text(products[index].title),
          subtitle: Text(products[index].price.toString()),
          trailing: Icon(Icons.add),
          onTap: (){
                            cart.add(products[index]);
          },
                            );
               },),
         
                        ),
                      );
      },
    );
  }

  IconData getIconForProduct(String title) {
    switch (title.toLowerCase()) {
      case 'apple':
        return Icons.apple;
      case 'banana':
        return Icons.lunch_dining;
      case 'mango':
        return Icons.emoji_food_beverage;
      case 'pineapple':
        return Icons.food_bank;
      case 'orange':
        return Icons.radar;
      case 'grapes':
        return Icons.grain;
      default:
        return Icons.shopping_basket;
    }
  }
}
