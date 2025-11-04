import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:blinkit_ui_flutter/widgets/textStyles.dart';
import 'package:flutter/material.dart';

class BestSellerScreen extends StatelessWidget {
  const BestSellerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset("assets/images/shopping-bag.png"),
              Text(
                "Reordering will be easy",
                textAlign: TextAlign.center,
                style: BlinkitTextStyles().commonTextStyles(
                  16,
                  FontWeight.w700,
                  BlinkitColor.blackColor,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "Items you order will show up here so you can buy them again easily.",
                textAlign: TextAlign.center,
                style: BlinkitTextStyles().commonTextStyles(
                  10,
                  FontWeight.w500,
                  BlinkitColor.blackColor.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
