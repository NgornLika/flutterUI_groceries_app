import 'package:flutter/material.dart';
import 'package:online_grocerise_app/groceries_app/account_view.dart';
import 'package:online_grocerise_app/groceries_app/beverages_view.dart';
import 'package:online_grocerise_app/groceries_app/explore.dart';
import 'package:online_grocerise_app/groceries_app/favorurite_view.dart';
import 'package:online_grocerise_app/groceries_app/filters_view.dart';
import 'package:online_grocerise_app/groceries_app/home_screen.dart';
import 'package:online_grocerise_app/groceries_app/login.dart';
import 'package:online_grocerise_app/groceries_app/mycard_view.dart';
import 'package:online_grocerise_app/groceries_app/number_phone.dart';
import 'package:online_grocerise_app/groceries_app/onbording.dart';
import 'package:online_grocerise_app/groceries_app/order_accepted.dart';
import 'package:online_grocerise_app/groceries_app/product_detail.dart';
import 'package:online_grocerise_app/groceries_app/select_location.dart';
import 'package:online_grocerise_app/groceries_app/sign_in.dart';
import 'package:online_grocerise_app/groceries_app/sign_up.dart';
import 'package:online_grocerise_app/groceries_app/splash_screen.dart';
import 'package:online_grocerise_app/groceries_app/verification.dart';

//widgit alt+enter
void main() {
  runApp(Root());
}

class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (context) => SplashScreen(),
        'orderAccepted': (context) => OrderAccepted(),
        'onboarding': (context) => Onboarding(),
        'signin': (context) => SignIn(),
        'numberPhone': (context) => NumberPhone(),
        'verification': (context) => Verification(),
        'selectLocation': (context) => SelectLocation(),
        'login': (context) => LoginScreen(),
        'signup': (context) => SignUp(),
        'homescreen': (context) => HomeScreen(),
        'productDetail': (context) => ProductDetail(),
        'explore': (context) => Explore(),
        'mycardView': (context) => MycartView(),
        'account': (context) => AccountView(),
        'beveragesView': (context) => BeveragesView(),
        'filtersView': (context) => FiltersView(),
        'favourite': (context) => FavoruriteView(),
      },
    );
  }
}
