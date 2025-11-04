import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:blinkit_ui_flutter/widgets/textStyles.dart';
import 'package:blinkit_ui_flutter/widgets/widgets.dart';
import 'package:flutter/material.dart';

class BestSellerScreen extends StatelessWidget {
  const BestSellerScreen({super.key});

  final List<Map<String, String>> topSellers = const [
    {
      "name": "Amul Taaza Toned Fresh Milk",
      "path": "assets/images/dairy.png",
      "time": "16 MINS",
      "price": "27",
    },
    {
      "name": "Potato (Aloo)",
      "path": "assets/images/patato.png",
      "time": "16 MINS",
      "price": "37",
    },
    {
      "name": "Hybrid Tomato",
      "path": "assets/images/tomato.png",
      "time": "16 MINS",
      "price": "38",
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Using Scaffold ensures the background color covers the whole screen
    return Scaffold(
      backgroundColor: BlinkitColor
          .whiteColor, // Assuming a white background for the whole screen
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50), // Initial spacing from the top
            // Shopping Cart Illustration
            Image.asset(
              "assets/images/shopping_cart.png", // Ensure this path is correct
              height: 150, // Adjusted size for better visual balance
            ),

            const SizedBox(height: 18),

            // Reordering Header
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

            // Reordering Sub-text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0),
              child: Text(
                "Items you order will show up here so you can buy them again easily.",
                textAlign: TextAlign.center,
                style: BlinkitTextStyles().commonTextStyles(
                  12, // Adjusted font size
                  FontWeight.w500,
                  BlinkitColor.blackColor.withOpacity(0.6),
                ),
              ),
            ),

            const SizedBox(height: 38),

            // Bestsellers Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Bestsellers",
                  style: BlinkitTextStyles().commonTextStyles(
                    20,
                    FontWeight.bold,
                    BlinkitColor.blackColor,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Bestsellers List
            SizedBox(
              height: 250, // Height adjusted for card contents
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                itemCount: topSellers.length,
                itemBuilder: (context, int index) {
                  final product = topSellers[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 12.0),
                    child: _BestSellerCard(
                      name: product["name"]!,
                      path: product["path"]!,
                      time: product["time"]!,
                      price: product["price"]!,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Widget to build the individual product card for optimization and clarity
class _BestSellerCard extends StatelessWidget {
  final String name;
  final String path;
  final String time;
  final String price;

  const _BestSellerCard({
    required this.name,
    required this.path,
    required this.time,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140, // Fixed width for horizontal scrolling item
      decoration: BoxDecoration(
        color: BlinkitColor.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Area
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  path,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              // ADD Button
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: BlinkitColor.whiteColor,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.green, width: 1.5),
                  ),
                  child: Text(
                    "ADD",
                    style: BlinkitTextStyles().commonTextStyles(
                      10,
                      FontWeight.bold,
                      Colors.green,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Product Details
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: BlinkitTextStyles().commonTextStyles(
                    12,
                    FontWeight.normal,
                    BlinkitColor.blackColor.withOpacity(0.8),
                  ),
                ),

                const SizedBox(height: 4),

                // Delivery Time
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 12,
                      color: Colors.black54,
                    ), // Timer icon
                    const SizedBox(width: 4),
                    Text(
                      time,
                      style: BlinkitTextStyles().commonTextStyles(
                        10,
                        FontWeight.w500,
                        Colors.black54,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                // Price
                Text(
                  "₹ $price",
                  style: BlinkitTextStyles().commonTextStyles(
                    16,
                    FontWeight.bold,
                    BlinkitColor.blackColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
