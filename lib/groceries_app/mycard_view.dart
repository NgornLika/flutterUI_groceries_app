import 'package:flutter/material.dart';
import 'package:online_grocerise_app/groceries_app/constant.dart';

class MycartView extends StatelessWidget {
  MycartView({super.key});

  final List<Map<String, dynamic>> listProduct = [
    {
      'name': 'Bell Pepper Red',
      'details': '1kg, Price',
      'price': 4.99,
      'image': 'assets/images/chilly.png',
    },
    {
      'name': 'Egg Chicken Red',
      'details': '4pcs, Price',
      'price': 1.99,
      'image': 'assets/images/eggs.png',
    },
    {
      'name': 'Organic Bananas',
      'details': '12kg, Price',
      'price': 3.00,
      'image': 'assets/images/banana.png',
    },
    {
      'name': 'Ginger',
      'details': '250gm, Price',
      'price': 2.99,
      'image': 'assets/images/ginger.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20.0),
        itemCount: listProduct.length,
        separatorBuilder: (context, index) => const Divider(),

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
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kBtnColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 110),
              ),
              onPressed: () {_showCheckoutModal(context);},
              child: const Text("Go to Checkout", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
          BottomNavigationBar(
            selectedItemColor: Colors.green,
            unselectedItemColor: Colors.grey,
            currentIndex: 2,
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

  // show checkout modal
  void _showCheckoutModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Checkout", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Delivery", style: TextStyle(fontSize: 18, color: Colors.grey),),
                  Row(
                    children: [
                      const Text("Select Method", style: TextStyle(fontSize: 17, )),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, size: 18,),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Payment", style: TextStyle(fontSize: 18, color: Colors.grey),),
                  Row(
                    children: [
                      Image.asset("assets/images/card.png", height: 30,width: 50,),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, size: 18,),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Promo Code", style: TextStyle(fontSize: 18, color: Colors.grey),),
                  Row(
                    children: [
                      const Text("Pick discount", style: TextStyle(fontSize: 17, )),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, size: 18,),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Total Cost", style: TextStyle(fontSize: 18, color: Colors.grey),),
                  Row(
                    children: [
                      const Text("\$13.97", style: TextStyle(fontSize: 17, )),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, size: 18,),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text("By placing an order you agree to our Terms and Conditions", style: TextStyle(color: Colors.grey)),
              ),

              SizedBox(
                width: double.infinity,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: kBtnColor,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      'orderAccepted',
                          (route) => false,
                    );
                  },
                  child: const Text("Place Order", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
        );
      }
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
            IconButton(
              icon: const Icon(Icons.close, color: Colors.grey),
              onPressed: () {},
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              children: [
                SizedBox(width: 40,),
                IconButton(icon: const Icon(Icons.remove, color: Colors.black), onPressed: () {}),
                const SizedBox(width: 10),
                const Text("1", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(width: 10),
                IconButton(icon: const Icon(Icons.add, color: kBtnColor), onPressed: () {}),
              ],
            ),
            Text("\$${product['price'].toStringAsFixed(2)}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}
