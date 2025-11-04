import 'package:blinkit_ui_flutter/screens/mainhomepage.dart';
import 'package:blinkit_ui_flutter/splashscreen.dart';
import 'package:flutter/widgets.dart';
import '../login.dart';

class AppRoutes {
  final Map<String, WidgetBuilder> routes = <String, WidgetBuilder>{
    BlinkitSplash.blinkitSplashPage: (BuildContext context) => BlinkitSplash(),

    BlinkitLoginPage.blinkitLoginPage: (BuildContext context) =>
        BlinkitLoginPage(),
    BlinkitMainHomepage.blinkitMainHomePage: (BuildContext context) =>
        BlinkitMainHomepage(),
  };
}
