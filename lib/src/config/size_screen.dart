import 'package:flutter/material.dart';

class GetSize {
  double getHeight(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return height;
  }

  double getWidth(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return width;
  }
}

const double bigSize = 22;
const double normalSize = 16;
const double smallSize = 12;
const double miniSize = 10;
