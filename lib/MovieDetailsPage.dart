import 'package:flutter/material.dart';

class MovieDetailsPage extends StatelessWidget {
  final String title;

  const MovieDetailsPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.deepOrange),
      body: Center(
        child: Text(
          "You selected $title 🎬",
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
