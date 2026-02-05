import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        elevation: 0,
      ),
      body: const Center(
        child: Text(
          'Welcome to Success Tips ',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
