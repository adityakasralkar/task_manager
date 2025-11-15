import 'package:flutter/material.dart';
import 'package:task_manager/app.dart';
import 'src/services/back4app_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Back4App
  await Back4AppService.initialize();

  // Test Back4App connection
  await Back4AppService.testConnection();

  runApp(const MyApp());
}



