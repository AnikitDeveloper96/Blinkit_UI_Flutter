import 'package:blinkit_ui_flutter/constants/colors.dart';
import 'package:blinkit_ui_flutter/widgets/textStyles.dart';
import 'package:flutter/cupertino.dart';

class BlinkitAppWidgets {
  /// homepage
  Widget diwaliWidget(String diwaliItemName, String imagepath) {
    return Container(
      width: 140,
      height: 180,
      margin: const EdgeInsets.only(left: 16, right: 12),
      decoration: BoxDecoration(
        color: BlinkitColor.diwaliBackgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 20, 4, 10),
            child: SizedBox(
              width: 120,
              child: Text(
                diwaliItemName,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: BlinkitTextStyles().commonTextStyles(
                  18,
                  FontWeight.bold,
                  BlinkitColor.blackColor,
                ),
              ),
            ),
          ),

          Container(
            margin: EdgeInsets.only(top: 50),
            child: Align(
              alignment: Alignment.center,
              child: Image.asset(
                imagepath,
                height: 110,
                width: 110,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  groceryWidget(String assetname, String itemName) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Image Container
        Container(
          height: 78,
          width: 78,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: BlinkitColor.productBackgroundColor,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Image.asset(
              assetname,
              height: 58,
              width: 58,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Item Name Text
        Flexible(
          child: Text(
            itemName,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: BlinkitTextStyles().commonTextStyles(
              14,
              FontWeight.w700,
              BlinkitColor.blackColor,
            ),
          ),
        ),
      ],
    );
  }

  bestSellercardWidget(
    String imagepath,
    String timing,
    String rupees,
    String sellerItemName,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 160,
                height: 160,
                color: BlinkitColor.whiteColor,
                child: Image.asset(imagepath, fit: BoxFit.cover),
              ),
            ),
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE4FBE7),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFF38934A), width: 1),
                ),
                child: Text(
                  "ADD",
                  style: BlinkitTextStyles().commonTextStyles(
                    14,
                    FontWeight.bold,
                    const Color(0xFF38934A),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Text(
            sellerItemName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: BlinkitTextStyles().commonTextStyles(
              16,
              FontWeight.w700,
              BlinkitColor.blackColor,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Row(
            children: [
              Image.asset("assets/images/timer.png", height: 16),
              const SizedBox(width: 4),
              Text(
                timing,
                style: BlinkitTextStyles().commonTextStyles(
                  14,
                  FontWeight.w400,
                  BlinkitColor.greyColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Row(
            children: [
              Text(
                "₹",
                style: BlinkitTextStyles().commonTextStyles(
                  20,
                  FontWeight.w700,
                  BlinkitColor.blackColor,
                ),
              ),
              Text(
                rupees,
                style: BlinkitTextStyles().commonTextStyles(
                  20,
                  FontWeight.w700,
                  BlinkitColor.blackColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
