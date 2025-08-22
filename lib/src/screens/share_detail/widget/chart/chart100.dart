import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/config/size_screen.dart';
import 'package:msvn/src/custom_Datetime_picker.dart';
import 'package:msvn/src/enums/stock_order_type.dart';

class Chart100 extends StatefulWidget {
  num ref;
  num raitoGreen;
  num raitoRed;
  num bestBidVol;
  num bestBidPrice;
  num bestOfferPrice;
  num bestOfferVol;
  Function(num, StockOrderType)? onTap;
  Chart100(
      {super.key,
      this.ref = 0,
      required this.raitoGreen,
      required this.raitoRed,
      required this.bestBidVol,
      required this.bestBidPrice,
      required this.bestOfferPrice,
      required this.bestOfferVol,
      this.onTap});

  @override
  State<Chart100> createState() => _Chart100State();
}

class _Chart100State extends State<Chart100> {
    @override
  Widget build(BuildContext context) {
    double width = GetSize().getWidth(context) - 30;
    double widthcolor = (width / 2 - 7) / 10;
    return Container(
      padding: EdgeInsets.fromLTRB(5, 2, 5, 2),
      width: width,
      height: GetSize().getHeight(context) / 35,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                widget.onTap!(
                    widget.bestBidPrice,
                    StockOrderType
                        .SELL); //nếu là giá mua tốt nhất thì trả lại trạng thái lệnh bán
              },
              child: Container(
                // height: 20,
                width: width / 2 - 7,
                child: Stack(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          color: Color.fromRGBO(17, 222, 99, 0.28),
                          width: widthcolor * widget.raitoGreen,
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          // crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              widget.bestBidVol.kMBGenerator(),
                              style: GlobalStyles.normalStyle.copyWith(
                                color: Color(0xFFE5E5E5),
                              ),
                            ),
                            Text(
                              double.parse(widget.bestBidPrice.toString())
                                  .toStringAsFixed(2),
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: double.parse(
                                              nf.format(widget.ref / 1000)) >
                                          double.parse(
                                              nf.format(widget.bestBidPrice))
                                      ? Colors.red
                                      : double.parse(nf
                                                  .format(widget.ref / 1000)) ==
                                              double.parse(nf
                                                  .format(widget.bestBidPrice))
                                          ? ColorConstants().yellow2MBKE
                                          : Color(0xFF11DE63)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: 4,
            ),
            InkWell(
              onTap: () {
                widget.onTap!(
                    widget.bestOfferPrice,
                    StockOrderType
                        .BUY); // nếu là giá bán tốt nhất thì trả lại trạng thái lệnh mua
              },
              child: Container(
                // color: Colors.white,
                // height: 20,
                width: width / 2 - 7,
                alignment: Alignment.centerRight,
                child: Stack(
                  children: [
                    Container(
                      color: Color.fromRGBO(252, 34, 34, 0.28),
                      width: widthcolor * widget.raitoRed,
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          // crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              double.parse(widget.bestOfferPrice.toString())
                                  .toStringAsFixed(2),
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: double.parse(
                                              nf.format(widget.ref / 1000)) >
                                          double.parse(
                                              nf.format(widget.bestOfferPrice))
                                      ? Colors.red
                                      : double.parse(nf
                                                  .format(widget.ref / 1000)) ==
                                              double.parse(nf.format(
                                                  widget.bestOfferPrice))
                                          ? ColorConstants().yellow2MBKE
                                          : Color(0xFF11DE63)),
                            ),
                            Text(widget.bestOfferVol.kMBGenerator(),
                                style: GlobalStyles.normalStyle
                                    .copyWith(color: Color(0xFFE5E5E5))),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
