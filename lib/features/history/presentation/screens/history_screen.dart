import 'package:flutter/material.dart';
import 'package:grocify/core/widgets/grocify_app_bar.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GrocifyAppBar(),
      body: Center(
        child: Text(
          'History Screen',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}