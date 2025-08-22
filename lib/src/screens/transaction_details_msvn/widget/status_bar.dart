import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

class StatusBar extends StatelessWidget {
  int type;
  StatusBar({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case 0:
        return Stack(
          children: [
            Container(
              height: 30,
              width: GetSize().getWidth(context) / 3,
              decoration: BoxDecoration(
                color: ColorConstants().grey16MBKE,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            // Container(
            //     height: 30,
            //     decoration: BoxDecoration(
            //       color: ColorConstants().blue1MBKE,
            //       borderRadius: BorderRadius.circular(15),
            //     ),
            //     width: GetSize().getWidth(context) / 5),
            Container(
              height: 30,
              width: GetSize().getWidth(context) / 3,
              alignment: Alignment.center,
              child: Text(
                LocaleKeys.Expire.tr(),
                style: GlobalStyles2.normalStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: textSize),
              ),
              decoration: BoxDecoration(
                color: ColorConstants().transparentMBKE,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ],
        );

        break;
      case 1:
        return Stack(
          children: [
            Container(
              height: 30,
              width: GetSize().getWidth(context) / 3,
              decoration: BoxDecoration(
                color: ColorConstants().grey16MBKE,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            Container(
              height: 30,
              width: GetSize().getWidth(context) / 3,
              alignment: Alignment.center,
              child: Text(
                //đã huỷ
                LocaleKeys.TO_OrderInfo_StatusCancelled.tr(),
                style: GlobalStyles2.normalStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: textSize),
              ),
              decoration: BoxDecoration(
                color: ColorConstants().transparentMBKE,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ],
        );
      case 2:
        return Stack(
          children: [
            Container(
              height: 30,
              width: GetSize().getWidth(context) / 3,
              decoration: BoxDecoration(
                color: ColorConstants().green1MBKE,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            Container(
              height: 30,
              width: GetSize().getWidth(context) / 3,
              alignment: Alignment.center,
              child: Text(
                LocaleKeys.Matched_all.tr(),
                style: GlobalStyles2.normalStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: textSize),
              ),
              decoration: BoxDecoration(
                color: ColorConstants().transparentMBKE,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ],
        );

      default:
        return Stack(
          children: [
            Container(
              height: 30,
              width: GetSize().getWidth(context) / 3,
              decoration: BoxDecoration(
                color: ColorConstants().grey16MBKE,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            Container(
                height: 30,
                decoration: BoxDecoration(
                  color: ColorConstants().blue1MBKE,
                  borderRadius: BorderRadius.circular(15),
                ),
                width: GetSize().getWidth(context) / 5),
            Container(
              height: 30,
              width: GetSize().getWidth(context) / 3,
              alignment: Alignment.center,
              child: Text(
                LocaleKeys.semi_match.tr(),
                style: GlobalStyles2.normalStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: textSize),
              ),
              decoration: BoxDecoration(
                color: ColorConstants().transparentMBKE,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ],
        );
    }
  }
}
