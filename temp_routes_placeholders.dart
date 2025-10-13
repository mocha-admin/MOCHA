import 'package:flutter/material.dart';

class PlaceholderRoutePage extends StatelessWidget {
  final String title;
  const PlaceholderRoutePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('임시 화면: $title')),
    );
  }
}
