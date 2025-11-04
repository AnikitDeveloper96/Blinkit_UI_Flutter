import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:blinkit_ui_flutter/widgets/textStyles.dart';
import 'package:flutter/material.dart';

class PrintScreen extends StatelessWidget {
  PrintScreen({super.key});

  final List<String> documents = const [
    "Price starting at rs 3/page",
    "Paper quality: 70 GSM",
    "Single side prints",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFFBF0CE),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 54),
              Text(
                "Print Store",
                textAlign: TextAlign.center,
                style: BlinkitTextStyles().commonTextStyles(
                  30,
                  FontWeight.w700,
                  BlinkitColor.blackColor,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "Blinkit ensures secure prints at every stage",
                textAlign: TextAlign.center,
                style: BlinkitTextStyles().commonTextStyles(
                  14,
                  FontWeight.w400,
                  BlinkitColor.blackColor.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: BlinkitColor.whiteColor,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Documents",
                      style: BlinkitTextStyles().commonTextStyles(
                        16,
                        FontWeight.bold,
                        BlinkitColor.blackColor,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...documents.map(
                              (text) => Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "✦",
                                      style: TextStyle(
                                        color: BlinkitColor.greyColor,
                                        fontSize: 10,
                                        height: 1.5,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      text,
                                      style: BlinkitTextStyles()
                                          .commonTextStyles(
                                            14,
                                            FontWeight.w400,
                                            BlinkitColor.greyColor,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF4AC44D),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text(
                                "Upload Files",
                                style: BlinkitTextStyles().commonTextStyles(
                                  14,
                                  FontWeight.w700,
                                  BlinkitColor.whiteColor,
                                ),
                              ),
                            ),
                          ],
                        ),

                        Image.asset(
                          "assets/images/printer.png",
                          height: 100,
                          width: 100,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
