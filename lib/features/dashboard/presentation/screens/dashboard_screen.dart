import 'package:flutter/material.dart';
import 'package:grocify/core/widgets/grocify_app_bar.dart';
import 'package:grocify/features/dashboard/presentation/widgets/dashboard_header.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GrocifyAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            DashboardHeader(),

            // We will add the remaining dashboard sections here.
          ],
        ),
      ),
    );
  }
}
