import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SuccessIcon extends StatelessWidget {
  const SuccessIcon({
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
            "assets/images/svg/circel.svg",
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 9,
              bottom: 8,
            ),
            child: SvgPicture.asset(
              "assets/images/svg/success_icon.svg",
            ),
          ),
        ],
      ),
    );
  }
}
