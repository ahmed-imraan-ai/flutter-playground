import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  final String title = "About";
  final String name = "Imraan";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [Text('About $name')],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.canPop() ? context.pop() : context.go('/'),
        tooltip: 'Back',
        child: const Icon(Icons.arrow_back),
      ),
    );
  }
}
