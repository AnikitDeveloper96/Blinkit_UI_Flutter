import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:blinkit_ui_flutter/widgets/appbar.dart';
import 'package:flutter/material.dart';

class BlinkitMainHomepage extends StatefulWidget {
  const BlinkitMainHomepage({super.key});

  @override
  State<BlinkitMainHomepage> createState() => _BlinkitMainHomepageState();
}

class _BlinkitMainHomepageState extends State<BlinkitMainHomepage> {
  @override
  Widget build(BuildContext context) {
    return BlinkitAppBar(
      backgroundColor: BlinkitColor.backgroundColor,
      bodyContent: Column(children: [
          Row(
            children: [],
          )
        ],
      ),
    );
  }
}
