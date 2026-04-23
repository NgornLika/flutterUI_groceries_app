import 'package:flutter/material.dart';
import 'package:online_grocerise_app/groceries_app/constant.dart';
import 'package:online_grocerise_app/groceries_app/onbording.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds:3)).then((val){
      Navigator.pushNamed(
          context, 'onboarding');
    });
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor, // Green Background
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(KLogoassetPath),
          ],
        ),
      ),
    );
  }
}
