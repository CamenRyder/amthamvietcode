import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ErrorIcon extends StatelessWidget {
  const ErrorIcon({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 38,
      height: 40,
      child: Stack(
        children: [
          SvgPicture.asset(
            "assets/images/svg/error1.svg",
          ),
          SvgPicture.asset(
            "assets/images/svg/error2.svg",
          ),
        ],
      ),
    );
  }
}
