import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/place_order/place_order_provider.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

class ButtonCustom extends StatelessWidget {
  StockOrderType? stockOrderType;
  double? width;

  ButtonCustom({
    super.key,
    required this.stockOrderType,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: width,
        height: 40,
        decoration: BoxDecoration(
          color: stockOrderType == StockOrderType.REPAIRSELL ||
                  stockOrderType == StockOrderType.REPAIRBUY
              ? ColorConstants.yellow2MBKED
              : stockOrderType == StockOrderType.BUY
                  ? ColorConstants.greenMBKED
                  : ColorConstants.red1MBKED,
          borderRadius: BorderRadius.circular(3),
        ),
        child: Center(
          child: stockOrderType == StockOrderType.REPAIRSELL ||
                  stockOrderType == StockOrderType.REPAIRBUY
              ? AutoSizeText(
                  LocaleKeys.repair.tr(),
                  minFontSize: 14,
                  maxFontSize: 18,
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE, fontSize: 18),
                )
              : stockOrderType == StockOrderType.BUY
                  ? AutoSizeText(
                      LocaleKeys.BUY.tr(),
                      minFontSize: 14,
                      maxFontSize: 18,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 18),
                    )
                  : AutoSizeText(
                      LocaleKeys.SELL.tr(),
                      minFontSize: 14,
                      maxFontSize: 18,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 18),
                    ),
        ));
  }
}

class DoubleButton extends StatelessWidget {
  String stockSymbol;
  double price;
  PriceboardItemModel priceboardItemModel;
  DoubleButton(
      {super.key,
      required this.stockSymbol,
      required this.priceboardItemModel,
      required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        InkWell(
          onTap: () {
            print("ghcc: " + price.toString());
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PlaceOrderProvider(
                  stockSymbol: stockSymbol, priorClose: price / 1000,
                  // priceboardItemModel: priceboardItemModel,
                ),
              ),
            );
          },
          child: ButtonCustom(
            stockOrderType: StockOrderType.BUY,
            width: GetSize().getWidth(context) / 2 - 50,
          ),
        ),
        InkWell(
          onTap: () {
            print("ghc: " + price.toString());
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PlaceOrderProvider(
                    stockSymbol: stockSymbol,
                    priorClose: price / 1000,
                    // priceboardItemModel: priceboardItemModel,
                    stockOrderType: StockOrderType.SELL),
              ),
            );
          },
          child: ButtonCustom(
            stockOrderType: StockOrderType.SELL,
            width: GetSize().getWidth(context) / 2 - 50,
          ),
        )
      ],
    );
  }
}
