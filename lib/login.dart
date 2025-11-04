import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:blinkit_ui_flutter/screens/mainhomepage.dart';
import 'package:blinkit_ui_flutter/widgets/textStyles.dart';
import 'package:flutter/material.dart';

class BlinkitLoginPage extends StatelessWidget {
  static const String blinkitLoginPage = "blinkitLoginPage";
  BlinkitLoginPage({super.key});

  // Helper function defined at the class level for clean code
  Widget _buildImageWidget(String path) {
    if (path.toLowerCase().endsWith('.png')) {
      return Image.asset(path, fit: BoxFit.contain);
    } else {
      // NOTE: This will handle PNGs, JPEGs, and pngs if you have pngPicture.asset commented out
      return Image.asset(path, fit: BoxFit.contain);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    List<String> titles = [
      "Grocery & Kitchen",
      "Snacks & Drinks",
      "Household Essentials",
    ];

    List<String> imagePaths = [
      "assets/images/vegetable.png",
      "assets/images/aata.png",
      "assets/images/oil.png",
      "assets/images/dairy.png",
      "assets/images/biscuit.png",
      "assets/images/museli.png",
      "assets/images/electronics.png",
      "assets/images/coffee.png",
      "assets/images/icecream.png",
      "assets/images/maggie.png",
    ];

    List<String> snacks = [
      "assets/images/chips.png",
      "assets/images/sweets.png",
      "assets/images/drinks.png",
      "assets/images/spreads.png",
      "assets/images/beauty.png",
    ];

    List<String> householdEssentials = [
      "assets/images/surfexcel.png",
      "assets/images/soap.png",
      "assets/images/deo.png",
      "assets/images/sofa.png",
      "assets/images/oil.png",
    ];

    return Scaffold(
      backgroundColor: BlinkitColor.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                height: 312,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 1.0,
                        ),
                    itemCount: imagePaths.length,
                    itemBuilder: (context, index) {
                      // CORRECT USAGE of _buildImageWidget helper
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          // decoration: BoxDecoration(
                          //   color: BlinkitColor.productBackgroundColor,
                          // ),
                          child: _buildImageWidget(
                            imagePaths[index],
                          ), // Now correctly using the asset path
                        ),
                      );
                    },
                  ),
                ),
              ),
              Container(
                width: screenWidth,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  // borderRadius: BorderRadius.only(
                  //   topLeft: Radius.circular(30.0),
                  //   topRight: Radius.circular(30.0),
                  // ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/blinkit_logo.png",
                      fit: BoxFit.cover,
                      height: 170,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "India’s last minute app",
                      style: BlinkitTextStyles().commonTextStyles(
                        22,
                        FontWeight.bold,
                        BlinkitColor.blackColor,
                      ),
                    ),
                    // User Profile Info
                    Padding(
                      padding: EdgeInsets.fromLTRB(13, 18, 13, 0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(255, 255, 255, 1),
                          borderRadius: BorderRadius.circular(10.0),
                          boxShadow: [
                            BoxShadow(
                              color: Color.fromRGBO(
                                0,
                                0,
                                0,
                                0.25,
                              ), // Shadow color: #000000 at 25% opacity
                              offset: Offset(
                                0,
                                0,
                              ), // <--- CHANGED: No X or Y offset
                              blurRadius: 4,
                              spreadRadius:
                                  2, // <--- CHANGED: Added spread radius to push shadow out on all sides
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Text(
                                  "Sundeep",
                                  style: BlinkitTextStyles().commonTextStyles(
                                    18,
                                    FontWeight.w600,
                                    BlinkitColor.blackColor,
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: Text(
                                "78277XXXXX",
                                style: BlinkitTextStyles().commonTextStyles(
                                  18,
                                  FontWeight.w700,
                                  BlinkitColor.greyColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 28.0),
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    BlinkitMainHomepage.blinkitMainHomePage,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: BlinkitColor.backgroundColor,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 15,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      "Login with ",
                                      style: BlinkitTextStyles()
                                          .commonTextStyles(
                                            20,
                                            FontWeight.bold,
                                            BlinkitColor.whiteColor,
                                          ),
                                    ),
                                    Text(
                                      "zomato",
                                      style: BlinkitTextStyles()
                                          .commonTextStyles(
                                            24,
                                            FontWeight.bold,
                                            BlinkitColor.whiteColor,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 28.0),

                              child: Text(
                                "Access your saved addresses from Zomato automatically!",
                                style: BlinkitTextStyles().commonTextStyles(
                                  12,
                                  FontWeight.bold,
                                  BlinkitColor.greyColor,
                                ),
                                maxLines: 3,
                              ),
                            ),
                            const SizedBox(height: 27),
                            Center(
                              child: Text(
                                "or login with phone number",
                                style: BlinkitTextStyles().commonTextStyles(
                                  20,
                                  FontWeight.w400,
                                  BlinkitColor.loginwithPhoneNumber,
                                ),
                              ),
                            ),
                            const SizedBox(height: 17),
                          ],
                        ),
                      ),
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
