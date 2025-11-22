import 'package:flutter/material.dart';
import 'pages/product_page.dart';
import 'pages/user_list_page.dart'; // pastikan import halaman user

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ecommerce Flutter',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const ProductPage(),
      routes: {
        '/UserListPage': (context) => const UserListPage(),
      },
    );
  }
}
