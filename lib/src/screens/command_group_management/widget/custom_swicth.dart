import 'package:flutter/material.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

class CustomSwicth extends StatefulWidget {
  StockOrderType? stockOrderType;
  Function(StockOrderType) onTap;
  CustomSwicth({super.key, required this.stockOrderType, required this.onTap});

  @override
  State<CustomSwicth> createState() => _CustomSwicthState();
}

class _CustomSwicthState extends State<CustomSwicth> {
  @override
  Widget build(BuildContext context) {
    if (widget.stockOrderType == null) {
      return SizedBox();
    }
    return InkWell(
      onTap: () {
        if (widget.stockOrderType == StockOrderType.BUY) {
          setState(() {
            widget.stockOrderType = StockOrderType.SELL;
          });

          widget.onTap(StockOrderType.SELL);
        } else {
          setState(() {
            widget.stockOrderType = StockOrderType.BUY;
          });

          widget.onTap(StockOrderType.BUY);
        }
      },
      child: Container(
        // margin: EdgeInsets.on,
        height: 35,
        width: 100,
        // ignore: sort_child_properties_last
        child: Row(
          mainAxisAlignment: widget.stockOrderType == StockOrderType.BUY
              ? MainAxisAlignment.start
              : MainAxisAlignment.end,
          children: [
            if (widget.stockOrderType == StockOrderType.BUY) ...[
              Container(
                height: 40,
                width: 50,
                // ignore: sort_child_properties_last
                child: Center(
                  child: AutoSizeText(
                    "Mua",
                    style: GlobalStyles.normalStyle
                        .copyWith(color: Colors.white, fontSize: textSize),
                  ),
                ),
                decoration: const BoxDecoration(
                    color: Color(0xFF11DE63),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
              ),
              Expanded(
                child: Center(
                  child: AutoSizeText(
                    "Bán",
                    style: GlobalStyles.normalStyle
                        .copyWith(color: Colors.white, fontSize: textSize),
                  ),
                ),
              ),
            ],
            if (widget.stockOrderType == StockOrderType.SELL) ...[
              Expanded(
                child: Center(
                  child: AutoSizeText(
                    "Mua",
                    style: GlobalStyles.normalStyle
                        .copyWith(color: Colors.white, fontSize: textSize),
                  ),
                ),
              ),
              Container(
                height: 50,
                width: 50,
                // ignore: sort_child_properties_last
                child: Center(
                  child: AutoSizeText(
                    "Bán",
                    style: GlobalStyles.normalStyle
                        .copyWith(color: Colors.white, fontSize: textSize),
                  ),
                ),
                decoration: const BoxDecoration(
                    color: Color(0xFFFC2222),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
              )
            ]
          ],
        ),
        decoration: BoxDecoration(
            color: Color(0xFF848D9C),
            borderRadius: BorderRadius.all(Radius.circular(10))),
      ),
    );
  }
}
