import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});
  final String title = "Details";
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
          children: [Text('Details $name')],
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
