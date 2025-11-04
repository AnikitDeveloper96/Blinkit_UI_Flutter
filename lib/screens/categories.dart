import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:blinkit_ui_flutter/widgets/textStyles.dart';
import 'package:blinkit_ui_flutter/widgets/widgets.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  final List<Map<String, dynamic>> _categoriesData = const [
    {
      "header": "Grocery & Kitchen",
      "items": [
        {"name": "Vegetables & Fruits", "path": "assets/images/vegetable.png"},
        {"name": "Atta, Dal & Rice", "path": "assets/images/aata.png"},
        {"name": "Oil, Ghee & Masala", "path": "assets/images/oil.png"},
        {"name": "Dairy, Bread & Milk", "path": "assets/images/dairy.png"},
        {"name": "Biscuits & Bakery", "path": "assets/images/biscuit.png"},
        {"name": "Dry Fruits & Cereals", "path": "assets/images/museli.png"},
        {
          "name": "Kitchen & Appliances",
          "path": "assets/images/electronics.png",
        },
        {"name": "Tea & Coffees", "path": "assets/images/coffee.png"},
        {"name": "Ice Creams & More", "path": "assets/images/icecream.png"},
        {"name": "Noodles & Snacks", "path": "assets/images/maggie.png"},
      ],
    },
    {
      "header": "Snacks & Drinks",
      "items": [
        {"name": "Chips", "path": "assets/images/chips.png"},
        {"name": "Sweets", "path": "assets/images/sweets.png"},
        {"name": "Soft Drinks", "path": "assets/images/drinks.png"},
        {"name": "Bread", "path": "assets/images/spreads.png"},
        {"name": "Beauty", "path": "assets/images/beauty.png"},
      ],
    },
    {
      "header": "Household Essentials",
      "items": [
        {"name": "Surf Excel", "path": "assets/images/surfexcel.png"},
        {"name": "Soap", "path": "assets/images/soap.png"},
        {"name": "Deo", "path": "assets/images/deo.png"},
        {"name": "Sofa", "path": "assets/images/sofa.png"},
        {"name": "Oil", "path": "assets/images/oil_hair.png"},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _categoriesData.map((category) {
          return _buildCategorySection(
            category['header'] as String,
            category['items'] as List<Map<String, dynamic>>,
          );
        }).toList(),
      ),
    );
  }

  // Optimized method to build the header and the GridView for a single category
  Widget _buildCategorySection(
    String header,
    List<Map<String, dynamic>> items,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.only(left: 16.0, bottom: 10, top: 25),
          child: Text(
            header,
            style: BlinkitTextStyles().commonTextStyles(
              20,
              FontWeight.bold,
              BlinkitColor.blackColor,
            ),
          ),
        ),

        // GridView of items
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: .48,
            ),
            itemBuilder: (context, int index) {
              final item = items[index];
              // Uses the correct keys "path" and "name"
              return SizedBox(
                child: BlinkitAppWidgets().groceryWidget(
                  item["path"]!,
                  item["name"]!,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
