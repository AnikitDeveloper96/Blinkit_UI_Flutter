import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:blinkit_ui_flutter/widgets/textStyles.dart';
import 'package:blinkit_ui_flutter/widgets/widgets.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, String>> diwaliItems = const [
    {
      "name": "Lights, Diyas & Candles",
      "path": "assets/images/diwali_candle.png",
    },
    {"name": "Diwali Gifts", "path": "assets/images/gifts.png"},
    {"name": "Appliances & Gadgets", "path": "assets/images/gadgets.png"},
    {"name": "Home & Living", "path": "assets/images/home_living.png"},
  ];

  final List<Map<String, String>> topSellers = const [
    {
      "name": "Golden Glass Wooden Lid Candle (Oudh)",
      "path": "assets/images/candle.png",
      "time": "16 MINS",
      "price": "79",
    },
    {
      "name": "Royal Gulab Jamun By Bikano",
      "path": "assets/images/gulab.png",
      "time": "16 MINS",
      "price": "79",
    },
    {
      "name": "Halidram's Best Seller Bhujia",
      "path": "assets/images/bhujia.png",
      "time": "16 MINS",
      "price": "79",
    },
  ];

  final List<Map<String, String>> groceryPath = const [
    {"name": "Vegetables & Fruits", "path": "assets/images/vegetable.png"},
    {"name": "Atta, Dal & Rice", "path": "assets/images/aata.png"},
    {"name": "Oil, Ghee & Masala", "path": "assets/images/oil.png"},
    {"name": "Dairy, Bread & Milk", "path": "assets/images/dairy.png"},
    {"name": "Biscuits & Bakery", "path": "assets/images/biscuit.png"},
  ];

  Widget diwaliCard(BuildContext context) {
    return Container(
      color: BlinkitColor.backgroundColor,
      width: MediaQuery.of(context).size.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(left: 16, right: 10),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Image.asset("assets/images/cracker_one.png"),
                Image.asset("assets/images/cracker_two.png"),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 18.0,
                    bottom: 22,
                    right: 6,
                    left: 16,
                  ),
                  child: Text(
                    "Mega Diwali Sale",
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: BlinkitTextStyles().commonTextStyles(
                      20,
                      FontWeight.w700,
                      BlinkitColor.whiteColor,
                    ),
                  ),
                ),

                Image.asset("assets/images/cracker_three.png"),
                Image.asset("assets/images/cracker_four.png"),
              ],
            ),
          ),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: diwaliItems.length,
              itemBuilder: (context, int index) {
                final item = diwaliItems[index];
                return BlinkitAppWidgets().diwaliWidget(
                  item["name"]!,
                  item["path"]!,
                );
              },
            ),
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          diwaliCard(context),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Text(
              "Top Sellers",
              style: BlinkitTextStyles().commonTextStyles(
                20,
                FontWeight.bold,
                BlinkitColor.blackColor,
              ),
            ),
          ),

          // Top Sellers List
          SizedBox(
            height: 315,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: topSellers.length,
              itemBuilder: (context, int index) {
                final product = topSellers[index];
                return Container(
                  width: 160,
                  margin: const EdgeInsets.only(right: 16),
                  child: BlinkitAppWidgets().bestSellercardWidget(
                    product["path"]!,
                    product["time"]!,
                    product["price"]!,
                    product["name"]!,
                  ),
                );
              },
            ),
          ),
          // Grocery & Kitchen Header
          Padding(
            padding: const EdgeInsets.only(left: 16.0, bottom: 10),
            child: Text(
              "Grocery & Kitchen",
              style: BlinkitTextStyles().commonTextStyles(
                20,
                FontWeight.bold,
                BlinkitColor.blackColor,
              ),
            ),
          ),

          // Grocery & Kitchen List (using the corrected structure)
          SizedBox(
            height: 150, // Adjusted height for smaller grocery widgets
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: groceryPath.length,
              itemBuilder: (context, int index) {
                final groceryproduct = groceryPath[index];
                return Container(
                  width: 78,
                  margin: const EdgeInsets.only(right: 16),
                  child: BlinkitAppWidgets().groceryWidget(
                    groceryproduct["path"]!,
                    groceryproduct["name"]!,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
