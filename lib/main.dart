import 'package:flutter/material.dart';
import 'package:uts_sitinurfatimah_2407810040017/MenuActivity.dart';
import 'package:uts_sitinurfatimah_2407810040017/loginActivity.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Menuactivity(),
    );
  }
}
