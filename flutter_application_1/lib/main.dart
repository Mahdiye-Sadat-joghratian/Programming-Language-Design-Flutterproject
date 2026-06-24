import 'package:flutter/material.dart';
import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/home_page.dart';
import 'package:flutter_application_1/categorypage.dart';
import 'package:flutter_application_1/products_page.dart';

import 'package:flutter_application_1/settings_page.dart';
import 'package:flutter_application_1/edit_profile_page.dart';
import 'package:flutter_application_1/cart_page.dart';
import 'package:flutter_application_1/orders_page.dart';
import 'package:flutter_application_1/wallet_page.dart';

import 'package:flutter_application_1/admin_dashboard.dart';
import 'package:flutter_application_1/manage_products.dart';
import 'package:flutter_application_1/manage_users.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'فروشگاه',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),

        '/home': (context) => HomePage(),
        '/category': (context) => Categorypage(),
        '/products': (context) => ProductsPage(),
        '/settings': (context) => SettingsPage(),
        '/editProfile': (context) => EditProfilePage(),
        '/cart': (context) => CartPage(),
        '/orders': (context) => OrdersPage(),
        '/wallet': (context) => WalletPage(),

        '/admin': (context) => AdminDashboard(),
        '/admin/products': (context) => ManageProductsPage(),
        '/admin/users': (context) => ManageUsersPage(),
      },
    );
  }
}
