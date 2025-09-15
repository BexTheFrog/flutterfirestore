import 'package:flutter/material.dart';
import 'package:flutter_firestore/pages/homepage.dart';

class FlutterFireStoreApp extends StatelessWidget {
  const FlutterFireStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter FireStore',
      home: const MyHomePage(title: 'Formulário'),
      debugShowCheckedModeBanner: false,
    );
  }
}
