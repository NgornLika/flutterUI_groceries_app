import 'package:flutter/material.dart';
import 'package:online_grocerise_app/groceries_app/constant.dart';
import 'package:online_grocerise_app/groceries_app/order_failed_popup.dart';

class FavoruriteView extends StatelessWidget {
  FavoruriteView({super.key});

  final List<Map<String, dynamic>> listProduct = [
    {
      'name': 'Sprite Can',
      'details': '325ml, Price',
      'price': 1.50,
      'image': 'assets/images/sprite.png',
    },
    {
      'name': 'Diet Cake',
      'details': '325ml, Price',
      'price': 1.99,
      'image': 'assets/images/diet.png',
    },
    {
      'name': 'Apple & Grape Juice',
      'details': '2L, Price',
      'price': 15.00,
      'image': 'assets/images/grape.png',
    },
    {
      'name': 'Coca Cola Can',
      'details': '325ml, Price',
      'price': 4.99,
      'image': 'assets/images/coca.png',
    },
    {
      'name': 'Pepsi Can',
      'details': '325ml, Price',
      'price': 4.99,
      'image': 'assets/images/pepsi.png',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favourite", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20.0),
        itemCount: listProduct.length,
        separatorBuilder: (context, index) => SizedBox(child: const Divider(), height: 50,),
        itemBuilder: (context, index) {
          var product = listProduct[index];
          return buildCartItem(product);
        },
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: kBtnColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 110),
              ),
              onPressed: () {showOrderFailedPopup(context);},
              child: const Text("Add All To Cart", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
          BottomNavigationBar(
            selectedItemColor: Colors.green,
            unselectedItemColor: Colors.grey,
            currentIndex: 3,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              String routeName = '';
              switch (index) {
                case 0:
                  routeName = 'homescreen';
                  break;
                case 1:
                  routeName = 'explore';
                  break;
                case 2:
                  routeName = 'mycardView';
                  break;
                case 3:
                  routeName = 'favourite';
                  break;
                case 4:
                  routeName = 'account';
                  break;
              }

              Navigator.pushNamedAndRemoveUntil(
                context,
                routeName,
                    (route) => false,
              );
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.store), label: "Shop"),
              BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
              BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
              BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favourite"),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildCartItem(Map<String, dynamic> product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            Image.asset(product['image'], height: 70, width: 70),
            const SizedBox(width: 30),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(product['details'], style: const TextStyle(color: Colors.grey, fontSize: 14)),
                ],
              ),
            ),
            Text("\$${product['price'].toStringAsFixed(2)}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, color: Colors.grey,size: 17,),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }
}
