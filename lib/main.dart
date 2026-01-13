import 'package:flutter/material.dart';
import 'package:jiji_assignment/core/utils/theme/theme.dart';
import 'package:jiji_assignment/features/landing/view/landing_view.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jiji AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: LandingView(),
    );
  }
}