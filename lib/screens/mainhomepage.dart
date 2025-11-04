import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:blinkit_ui_flutter/screens/bestsellers.dart';
import 'package:blinkit_ui_flutter/screens/categories.dart';
import 'package:blinkit_ui_flutter/screens/homescreen.dart';
import 'package:blinkit_ui_flutter/screens/print.dart';
import 'package:blinkit_ui_flutter/widgets/textStyles.dart';
import 'package:flutter/material.dart';

class BlinkitMainHomepage extends StatefulWidget {
  static const String blinkitMainHomePage = "blinkitMainHomePage";
  const BlinkitMainHomepage({super.key});

  @override
  State<BlinkitMainHomepage> createState() => _BlinkitMainHomepageState();
}

class _BlinkitMainHomepageState extends State<BlinkitMainHomepage> {
  final double _customAppBarHeight = 180;

  int _selectedIndex = 0;

  final List<String> _navIcons = [
    "assets/images/home.png",
    "assets/images/shopping-bag.png",
    "assets/images/category.png",
    "assets/images/printer_navbar.png",
  ];

  final List<Widget> pages = [
    HomePage(),

    const BestSellerScreen(),
    CategoriesScreen(),
    PrintScreen(),
  ];

  BottomNavigationBarItem _buildNavItem(String assetPath, int index) {
    final bool isSelected = _selectedIndex == index;

    return BottomNavigationBarItem(
      label: "",
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 🔹 Top indicator line
          Container(
            height: 3,
            width: 42,
            margin: const EdgeInsets.only(bottom: 5),
            decoration: BoxDecoration(
              color: isSelected ? BlinkitColor.blackColor : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Image.asset(
              assetPath,
              height: 30,
              color: isSelected
                  ? BlinkitColor.blackColor
                  : BlinkitColor.greyColor,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _selectedIndex == 3
          ? Color(0xFFFBF0CE)
          : BlinkitColor.whiteColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(_customAppBarHeight),
        child: AppBar(
          backgroundColor: _selectedIndex == 0
              ? BlinkitColor.backgroundColor
              : BlinkitColor.appbarBackgroundColor,
          elevation: 0,

          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0, top: 5.0),
              child: Container(
                width: 38,
                height: 38,
                decoration: const BoxDecoration(
                  color: BlinkitColor.blackColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person,
                  color: BlinkitColor.whiteColor,
                  size: 20,
                ),
              ),
            ),
          ],

          flexibleSpace: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 15),
              child: SingleChildScrollView(
                physics: NeverScrollableScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 50),

                    Text(
                      "Blinkit in",
                      style: BlinkitTextStyles().commonTextStyles(
                        20,
                        FontWeight.w700,
                        BlinkitColor.whiteColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "16 minutes",
                      style: BlinkitTextStyles().commonTextStyles(
                        20,
                        FontWeight.w700,
                        BlinkitColor.whiteColor,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Text(
                          "HOME - Sujal Dave, Ratanada, Jodhpur (Raj)",
                          style: BlinkitTextStyles().commonTextStyles(
                            15,
                            FontWeight.w700,
                            BlinkitColor.whiteColor,
                          ),
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down,
                          color: BlinkitColor.whiteColor,
                          size: 20,
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: BlinkitColor.whiteColor,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                          hintText: 'Search "ice-cream"',
                          hintStyle: BlinkitTextStyles().commonTextStyles(
                            16,
                            FontWeight.normal,
                            BlinkitColor.greyColor,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: BlinkitColor.greyColor,
                          ),
                          suffixIcon: Container(
                            width: 50,
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.mic,
                              color: BlinkitColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: BlinkitColor.whiteColor,
        selectedItemColor: BlinkitColor.blackColor,
        unselectedItemColor: BlinkitColor.greyColor,
        elevation: 10,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: List.generate(
          _navIcons.length,
          (index) => _buildNavItem(_navIcons[index], index),
        ),
      ),
    );
  }
}
