import 'package:flutter/material.dart';

class NewCheckupScreen extends StatelessWidget {
  const NewCheckupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Maternal Check-up'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Check-up Form UI will be here'),
      ),
    );
  }
}
