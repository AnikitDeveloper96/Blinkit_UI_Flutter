import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart' show SchedulerBinding;
import 'package:flutter_svg/svg.dart';

class BlinkitSplash extends StatefulWidget {
  const BlinkitSplash({super.key});

  @override
  State<BlinkitSplash> createState() => _BlinkitSplashState();
}

class _BlinkitSplashState extends State<BlinkitSplash> {
  static const Color _blinkitYellow = Color(0xFFFDD835);
  static const Color _blinkitGreen = Color(0xFF4CAF50);

  @override
  void initState() {
    super.initState();
     SchedulerBinding.instance.addPostFrameCallback((_) {
      // Simulate app loading time
      Future.delayed(const Duration(seconds: 2), () {
        // Navigate to the login screen and replace the splash route
        Navigator.of(context).pushReplacementNamed('/login');
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final logoFontSize = screenWidth * 0.15;
    final taglineFontSize = screenWidth * 0.045;

    return Scaffold(
      backgroundColor: _blinkitYellow,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontFamily: 'Arial',
                  fontSize: logoFontSize,
                  fontWeight: FontWeight.w900,
                  height: 1.0,
                ),
                children: const <TextSpan>[
                  TextSpan(
                    text: 'blink',
                    style: TextStyle(color: Colors.black),
                  ),
                  TextSpan(
                    text: 'it',
                    style: TextStyle(color: _blinkitGreen),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Text(
              "India's Last Minute App",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: taglineFontSize,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
