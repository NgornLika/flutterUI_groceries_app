import 'package:flutter/material.dart';

class Explore extends StatelessWidget {
  Explore({super.key});

  final List<Map<String, String>> listProduct = [
    {'name': 'Fresh Fruits \n & Vegetable', 'image': 'assets/images/vigetable.png'},
    {'name': 'Cooking Oil & Ghee', 'image': 'assets/images/oil.png'},
    {'name': 'Meat & Fish', 'image': 'assets/images/meat.png'},
    {'name': 'Bakery & Snacks', 'image': 'assets/images/cake.png'},
    {'name': 'Dairy & Eggs', 'image': 'assets/images/eggs.png'},
    {'name': 'Beverages', 'image': 'assets/images/drink.png'},
    {'name': 'Fresh Fruits \n & Vegetable', 'image': 'assets/images/vigetable.png'},
    {'name': 'Cooking Oil & Ghee', 'image': 'assets/images/oil.png'},
  ];

  final List<Color> cardColors = [
    Colors.green.shade50,
    Colors.deepOrange.shade50,
    Colors.red.shade50,
    Colors.purple.shade50,
    Colors.blue.shade50,
    Colors.lime.shade50,
    Colors.teal.shade50,
    Colors.pink.shade50,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Center(
          child: Text(
            "Find Products",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                hintText: "Search Store",
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                itemCount: listProduct.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  return _buildProductCard(context, listProduct[index], cardColors[index % cardColors.length]);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: 1,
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
    );
  }

  Widget _buildProductCard(BuildContext context, Map<String, String> product, Color cardColor) {
    return TextButton(
      onPressed: () {
        Navigator.pushNamed(context, 'beveragesView');
      },
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
      ),
      child: Container(
        width: 180,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade300, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              spreadRadius: 2,
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(product['image']!, height: 90),
            const SizedBox(height: 10),
            Text(
              product['name']!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
