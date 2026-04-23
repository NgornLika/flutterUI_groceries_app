import 'package:flutter/material.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                Image.asset(
                  'assets/images/vigetable.jpg', // Ensure this exists in pubspec.yaml
                  width: screenWidth,
                  fit: BoxFit.cover,
                ),
              ],
            ),

            const SizedBox(height: 50),
            const Text(
              'Get your groceries \nwith Nectar',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 20),

            // Phone Number Input
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                // border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child:Column(
                children: [
                  Row(
                    children: [
                      Image.network(
                        'https://upload.wikimedia.org/wikipedia/commons/thumb/8/83/Flag_of_Cambodia.svg/1920px-Flag_of_Cambodia.svg.png',
                        width: 30,
                        height: 20,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 10),
                      const Text("+855", style: TextStyle(fontSize: 16)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                          ),
                          onTap: (){
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              'numberPhone',
                                  (route) => false,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5,),
                  Row(
                    children: [
                      Container(width: 330, height: 1, color: Colors.grey.shade300),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 35),
            // Divider
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 10),
                const Text("Or connect with social media"),
                const SizedBox(width: 10),
              ],
            ),
            const SizedBox(height: 30),
            // Social Buttons
            socialButton(
              text: "Continue with Google",
              icon: Icons.g_mobiledata_sharp,
              color: Colors.blue.shade600,
            ),
            const SizedBox(height: 15),
            socialButton(
              text: "Continue with Facebook",
              icon: Icons.facebook_outlined,
              color: Colors.blue.shade800,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Custom Social Button Widget
  Widget socialButton({required String text, required IconData icon, required Color color}) {
    return Container(
      width: 310,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
