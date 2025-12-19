import 'package:flutter/material.dart';
import 'package:pharmacy_project/model/cart_model.dart';


class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartItems = Cart.getCartItems();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"),
        backgroundColor: Color.fromARGB(255, 76, 141, 95),
      ),
      body: ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.asset(cartItems[index].imgpath),
            title: Text(cartItems[index].name),
            subtitle: Text("\$${cartItems[index].price.toStringAsFixed(2)}"),
          );
        },
      ),
    );
  }
}
