import 'package:flutter/material.dart';
import 'package:pharmacy_project/model/item.dart';
import 'package:pharmacy_project/pages/details_screen.dart';
import 'package:pharmacy_project/model/cart_model.dart';
import 'package:pharmacy_project/pages/cart_page.dart';

class HOME extends StatelessWidget {
  const HOME({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 80),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 50,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 76, 141, 95),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  "50% OFF on Products",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 2 / 1,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 100,
                  ),
                  itemCount: items.length,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Details(product: items[index]),
                          ),
                        );
                      },
                      child: GridTile(
                        child: Stack(
                          children: [
                            Positioned(
                              top: -1,
                              bottom: -19,
                              right: 1,
                              left: 0,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(55),
                                child: Image.asset(items[index].imgpath),
                              ),
                            ),
                          ],
                        ),
                        footer: GridTileBar(
                          backgroundColor: Colors.grey,
                          trailing: IconButton(
                            color: Colors.white,
                            onPressed: () {
                              Cart.addToCart(items[index]);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('${items[index].name} added to cart')),
                              );
                            },
                            icon: Icon(Icons.add),
                          ),
                          leading: Text("\$ ${items[index].price}"),
                          title: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "Restores the body's natural balance",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        drawer: Drawer(
          child: Column(
            children: [
              Column(
                children: [
                  UserAccountsDrawerHeader(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(""),
                        fit: BoxFit.cover,
                      ),
                    ),
                    currentAccountPicture: CircleAvatar(
                      radius: 55,
                      backgroundImage: AssetImage(
                        "assets/img/03ac51679a92610c3d87c1e3be2e9123.jpg",
                      ),
                    ),
                    accountEmail: Text(
                      "ramy@yahoo.com",
                      style: TextStyle(color: Colors.black),
                    ),
                    accountName: Text(
                      "ramy ali ",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  ListTile(
                    title: Text("Home"),
                    leading: Icon(Icons.home),
                    onTap: () {},
                  ),
                  ListTile(
                    title: Text("My products"),
                    leading: Icon(Icons.add_shopping_cart),
                    onTap: () {},
                  ),
                  ListTile(
                    title: Text("About"),
                    leading: Icon(Icons.help_center),
                    onTap: () {},
                  ),
                  ListTile(
                    title: Text("Logout"),
                    leading: Icon(Icons.exit_to_app),
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 76, 141, 95),
          title: Text(
            "PharmaCloud",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            PopupMenuButton<String>(
              onSelected: (value) {
                print("Selected category: \$value");
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                PopupMenuItem<String>(
                  value: 'medicine',
                  child: Text('Medicines'),
                ),
                PopupMenuItem<String>(
                  value: 'skincare',
                  child: Text('Skincare'),
                ),
                PopupMenuItem<String>(
                  value: 'vitamins',
                  child: Text('Vitamins'),
                ),
                PopupMenuItem<String>(
                  value: 'personal',
                  child: Text('Personal Care'),
                ),
              ],
              icon: Icon(Icons.category),
            ),
            Row(
              children: [
                Stack(
                  children: [
                    Positioned(
                      bottom: 21,
                      child: Container(
                        child: Text(
                          "8",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                        ),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(211, 164, 255, 193),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CartPage()),
                        );
                      },
                      icon: Icon(Icons.add_shopping_cart, size: 30),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Text("\$13", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
