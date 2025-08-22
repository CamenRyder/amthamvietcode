import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market_place/model/industry_model.dart';

// ignore: must_be_immutable
class StockOfIndustryWidget extends StatelessWidget {
  final IndustryModel industry;

  StockOfIndustryWidget(
      {super.key,
      required this.industry,
      required this.onTap,
      required this.onPinTap,
      required this.widgetWidth});
  Function onTap;
  Function onPinTap;
  double widgetWidth;

  Color _getTextColor(double percent) {
    if (percent > 5) return Colors.purple; // > 5% thì tím
    if (percent < 0) return Colors.red; // < -5% thì xâm
    return Colors.green; // còn lại xanh lá
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widgetWidth,
      width: widgetWidth,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(19),
          onTap: () => onTap(),
          child: Card(
            elevation: 2,
            color: ColorConstants().black3MBKE,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: 15, vertical: 15), //(18), // Responsive padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 3),
                  Text(
                    industry.name,
                    maxLines: 2,
                    style: GlobalStyles.normalStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        height: 1,
                        overflow: TextOverflow.ellipsis,
                        color: ColorConstants().white1MBKE),
                  ),
                  Expanded(child: SizedBox()),
                  Row(
                    children: [
                      Expanded(
                          child: ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          var item = industry.topStocks[index];
                          String changePercent = item.changePercent < 0
                              ? "${item.changePercent.toStringAsFixed(2)}%"
                              : "+${item.changePercent.toStringAsFixed(2)}%";
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AutoSizeText(
                                item.code,
                                maxFontSize: 10,
                                minFontSize: 8,
                                style: GlobalStyles.normalStyle.copyWith(
                                  fontWeight: FontWeight.w400,
                                  overflow: TextOverflow.ellipsis,
                                  color: ColorConstants().white1MBKE,
                                ),
                              ),
                              AutoSizeText(
                                changePercent,
                                maxFontSize: 10,
                                minFontSize: 8,
                                style: GlobalStyles.normalStyle.copyWith(
                                  overflow: TextOverflow.ellipsis,
                                  color: _getTextColor(item.changePercent),
                                ),
                                textAlign: TextAlign.right,
                              ),
                            ],
                          );
                        },
                      )),
                      Container(
                        padding: EdgeInsets.all(widgetWidth > 300 ? 7 : 5),
                        margin: EdgeInsets.only(left: 7, top: 15),
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: ColorConstants().grey14MBKE,
                            ),
                            borderRadius: BorderRadius.circular(85),
                            color: ColorConstants().grey14MBKE),
                        child: Transform.rotate(
                          angle:
                              -207, // gán cứng, đừng đổi -> góc xoay của pin icon
                          child: Icon(LucideIcons.pin,
                              size: widgetWidth / 13,
                              color: ColorConstants().white1MBKE),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
