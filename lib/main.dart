import 'package:auto_swift_1/features/admin/presentation/admin_page.dart';
import 'package:auto_swift_1/features/home/home_page.dart';
import 'package:auto_swift_1/features/log/presentation/login_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}