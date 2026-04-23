import 'package:flutter/material.dart';
import 'package:online_grocerise_app/groceries_app/constant.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(top: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Ensures alignment from left
          children: <Widget>[
            Center(
              child: Image.asset(
                'assets/images/ocarrot.png',
                width: 80,
                height: 80,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 100),

            Container(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Enter your credentials to continue',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            TextField(
              decoration: InputDecoration(
                label: Text("Username"),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                label: Text("Email"),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                  label: Text("Password"),
                  suffixIcon:IconButton(
                    icon: const Icon(Icons.visibility_off),
                    onPressed: () {},
                  )
              ),
            ),
            const SizedBox(height: 30),
            Wrap(
              alignment: WrapAlignment.start,
              children: [
                const Text(
                  "By continuing you agree to our ",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "Terms of Service",
                    style: TextStyle(
                      fontSize: 14,
                      color: kBtnColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Text(
                  " and ",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "Privacy Policy.",
                    style: TextStyle(
                      fontSize: 14,
                      color: kBtnColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            // Log In Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kBtnColor,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {},
              child: const Text(
                "Sign Up",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),

            // Signup Text
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Already have an account? ",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      'signin',
                          (route) => false,
                    );
                  },
                  child: Text(
                    "Signin",
                    style: TextStyle(
                      fontSize: 14,
                      color: kBtnColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
