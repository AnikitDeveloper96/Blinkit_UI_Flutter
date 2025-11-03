import 'package:flutter/cupertino.dart';

class BlinkitTextStyles {
  commonTextStyles(double fontsize,FontWeight fontweight,Color textColor) {
    return TextStyle(
      fontSize: fontsize,
      fontWeight: fontweight,
      overflow: TextOverflow.ellipsis,
      color: textColor,
    
    );
  }
}
