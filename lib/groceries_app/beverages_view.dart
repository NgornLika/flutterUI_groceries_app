import 'package:flutter/material.dart';
import 'package:online_grocerise_app/groceries_app/constant.dart';

class BeveragesView extends StatelessWidget {
  BeveragesView({super.key});

  final List<Map<String, String>> listProduct = [
    {'name': 'Diet Coke', 'details': '355ml, Price', 'price': '\$1.99', 'image': 'assets/images/diet.png'},
    {'name': 'Sprite Can', 'details': '325ml, Price', 'price': '\$1.50', 'image': 'assets/images/sprite.png'},
    {'name': 'Apple & Grape Juice', 'details': '2L, Price', 'price': '\$15.99', 'image': 'assets/images/grape.png'},
    {'name': 'Orange Juice', 'details': '2L, Price', 'price': '\$15.99', 'image': 'assets/images/orange.png'},
    {'name': 'Coca Cola Can', 'details': '325ml, Price', 'price': '\$4.99', 'image': 'assets/images/coca.png'},
    {'name': 'Pepsi Can', 'details': '330ml, Price', 'price': '\$4.99', 'image': 'assets/images/pepsi.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left_rounded, size: 32, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Beverages',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.sort, color: Colors.black87),
            onPressed: () {
              Navigator.pushNamed(context, 'filtersView');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.builder(
          itemCount: listProduct.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            var product = listProduct[index];
            return buildProductItem(
              product['name']!,
              product['details']!,
              product['price']!,
              product['image']!,
            );
          },
        ),
      ),
    );
  }

  Widget buildProductItem(String name, String details, String price, String imagePath) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Center(child: Image.asset(imagePath, height: 90, fit: BoxFit.contain)),
            const SizedBox(height: 20),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            SizedBox(height: 10,),
            Text(details, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                FloatingActionButton(
                  heroTag: name,
                  onPressed: () {},
                  mini: true,
                  backgroundColor: kBtnColor,
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
