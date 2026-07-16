import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String username = "Aissa";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Hello, $username",
          style: TextStyle(
            color: Colors.black,
            fontSize: 32,
          ),
        ),
      ),
      body: Column(),
    );
  }
}

