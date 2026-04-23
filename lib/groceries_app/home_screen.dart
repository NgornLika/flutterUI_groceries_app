import 'package:flutter/material.dart';
import 'package:online_grocerise_app/groceries_app/constant.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("assets/images/ocarrot.png", width: 35,),
                ],
              ),
              SizedBox(height: 5,),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_on, size: 16, color: Colors.grey),
                  const SizedBox(width: 4), 
                  const Text(
                    "Phnom Penh, Cambodia",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ],
              )
            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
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
              // Banner Section
              Container(
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: const DecorationImage(
                    image: AssetImage("assets/images/banner.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              buildSectionTitle("Exclusive Offer"),
              const SizedBox(height: 5),
              productListOffer(),
              const SizedBox(height: 20),
              // Best Selling
              buildSectionTitle("Best Selling"),
              const SizedBox(height: 5),
              productListBeatSell(),
            ],
          ),
        ),
      ),
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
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
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Shop",),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favourite"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
        ],
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        TextButton(
          onPressed: () {},
          child: const Text("See all", style: TextStyle(color: Colors.green)),
        ),
      ],
    );
  }
  // List View
  Widget productListOffer() {
    return SizedBox(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          buildProductItem("Organic Bananas", "7pcs, Priceg", "\$4.99", "assets/images/banana.png"),
          buildProductItem("Red Apple", "1kg, Priceg", "\$4.99", "assets/images/apple.png"),
          buildProductItem("Bell Pepper Red", "1kg, Priceg", "\$2.99", "assets/images/chilly.png"),
        ],
      ),
    );
  }
  Widget productListBeatSell() {
    return SizedBox(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          buildProductItem("Bell Pepper Red", "1kg, Priceg", "\$2.99", "assets/images/chilly.png"),
          buildProductItem("Ginger", "2kg, Priceg", "\$4.99", "assets/images/ginger.png"),
          buildProductItem("Red Apple", "1kg, Priceg", "\$4.99", "assets/images/apple.png"),
        ],
      ),
    );
  }
  // Product Item Card
  Widget buildProductItem(String name, String details, String price, String imagePath) {
    return Container(
      width: 160,
      height: 250,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(
          color: Colors.grey,
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(imagePath, height: 60, width: double.infinity, fit: BoxFit.contain),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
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
    );
  }
}
