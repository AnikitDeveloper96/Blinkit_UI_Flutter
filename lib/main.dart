import 'package:blinkit_ui_flutter/routes.dart';
import 'package:blinkit_ui_flutter/splashscreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: AppRoutes().routes,
      title: 'Flutter Demo',
      home: BlinkitSplash(),
    );
  }
}
