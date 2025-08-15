import 'package:flutter/material.dart';
import 'core/di/dependency_injection.dart';
import 'presentation/app.dart';

void main() {
  // Initialize dependency injection
  DependencyInjection.init();
  runApp(const NewsApp());
}