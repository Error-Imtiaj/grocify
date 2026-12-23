import 'package:flutter/material.dart';
import 'package:grocify/app/grocify_app.dart';
import 'package:grocify/core/database/app_database.dart';
import 'package:grocify/core/di/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  // Open and initialize the database before launching the app.
  await getIt<AppDatabase>().database;

  runApp(const GrocifyApp());
}