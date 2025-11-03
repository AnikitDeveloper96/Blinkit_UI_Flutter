import 'package:flutter/widgets.dart';
import '../login.dart';
import '../screens/mainhomepage.dart';

/// A map containing all named routes and their corresponding widget builders.
final Map<String, WidgetBuilder> blinkitRoutes = <String, WidgetBuilder>{
  '/login': (context) => BlinkitLoginPage(),
  '/home': (context) => const BlinkitMainHomepage(),
};
