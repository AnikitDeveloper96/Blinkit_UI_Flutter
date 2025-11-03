import 'package:blinkit_ui_flutter/login.dart';
import 'package:blinkit_ui_flutter/screens/mainhomepage.dart';
import 'package:blinkit_ui_flutter/splashscreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final Map<String, WidgetBuilder> blinkitRoutes = <String, WidgetBuilder>{
    '/login': (context) => BlinkitLoginPage(),
    '/home':(context)=>BlinkitMainHomepage()
  };
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: blinkitRoutes,

      title: 'Flutter Demo',
      home: BlinkitSplash(),
    );
  }
}
