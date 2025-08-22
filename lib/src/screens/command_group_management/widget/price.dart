import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/src/widgets/constants.dart';

class PriceData extends StatelessWidget {
  num realPrice;
  num percent;
  num t;
  num s;
  num tc;
  num tb;
  num sellVolume;
  num price;
  PriceData({
    required this.realPrice,
    required this.percent,
    required this.t,
    required this.s,
    required this.tc,
    required this.tb,
    required this.sellVolume,
    required this.price,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text.rich(
                TextSpan(
                    text: "$realPrice",
                    style: GlobalStyles2.boldStyle.copyWith(
                      color: ColorConstants().green3MBKE,
                      fontSize: appBarSize + 15,
                    ),
                    children: [
                      TextSpan(
                        text: "(+$percent%)",
                        style: GlobalStyles2.boldStyle.copyWith(
                          color: ColorConstants().green3MBKE,
                          fontSize: appBarSize,
                        ),
                      ),
                    ]),
              ),
            ),
            Container(
              alignment: Alignment.bottomCenter,
              padding: const EdgeInsets.only(
                left: 15,
              ),
              width: 180,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Trần
                  Text.rich(
                    TextSpan(
                        text: "Trần\n",
                        style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().grey20MBKE,
                          fontSize: textSize,
                        ),
                        children: [
                          TextSpan(
                            text: t.convertDoubleNumberUS(),
                            style: GlobalStyles2.boldStyle.copyWith(
                              fontWeight: FontWeight.w700,
                              color: ColorConstants().purple3,
                              fontSize: textSize,
                            ),
                          )
                        ]),
                  ),
                  //Sàn
                  Text.rich(
                    TextSpan(
                        text: "Sàn\n",
                        style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().grey20MBKE,
                          fontSize: textSize,
                        ),
                        children: [
                          TextSpan(
                            text: s.convertDoubleNumberUS(),
                            style: GlobalStyles2.boldStyle.copyWith(
                              fontWeight: FontWeight.w700,
                              color: ColorConstants().mainColor,
                              fontSize: textSize,
                            ),
                          )
                        ]),
                  ),
                  //TC
                  Text.rich(
                    TextSpan(
                        text: "TC\n",
                        style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().grey20MBKE,
                          fontSize: textSize,
                        ),
                        children: [
                          TextSpan(
                            text: tc.convertDoubleNumberUS(),
                            style: GlobalStyles2.boldStyle.copyWith(
                              fontWeight: FontWeight.w700,
                              color: ColorConstants().yellow4MBKE,
                              fontSize: textSize,
                            ),
                          )
                        ]),
                  ), //TB
                  Text.rich(
                    TextSpan(
                        text: "TB\n",
                        style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().grey20MBKE,
                          fontSize: textSize,
                        ),
                        children: [
                          TextSpan(
                            text: tb.convertDoubleNumberUS(),
                            style: GlobalStyles2.boldStyle.copyWith(
                              fontWeight: FontWeight.w700,
                              color: ColorConstants().green3MBKE,
                              fontSize: textSize,
                            ),
                          )
                        ]),
                  )
                ],
              ),
            )
          ],
        ),
        //KL có thể bán + Giá vốn
        Container(
          margin: const EdgeInsets.only(top: 15, bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Theme.of(context).shadowColor,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BuildRow(
                title: LocaleKeys.purchasingPower.tr(),
                text: sellVolume.convertNumberUS(),
                // fontWeightText: FontWeight.w500,
              ),
              const SizedBox(
                height: 5,
              ),
              BuildRow(
                title: LocaleKeys.volume_can_be_sold.tr(),
                text: price.convertDoubleNumberUS(),
                // fontWeightText: FontWeight.w500,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
