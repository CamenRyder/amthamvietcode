import 'package:flutter/material.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/main.dart';

class CustomSwicth extends StatefulWidget {
  StockOrderType? stockOrderType;
  Function()? onTap;
  CustomSwicth({super.key, required this.stockOrderType, this.onTap});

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
      onTap: widget.onTap,
      child: Container(
        // height: 30,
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
                        .copyWith(color: Colors.white, fontSize: 18),
                  ),
                ),
                decoration: const BoxDecoration(
                    color: Color(0xFF11DE63),
                    borderRadius: BorderRadius.all(Radius.circular(4))),
              ),
              Expanded(
                child: Center(
                  child: AutoSizeText(
                    "Bán",
                    style: GlobalStyles.normalStyle
                        .copyWith(color: Colors.white, fontSize: 18),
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
                        .copyWith(color: Colors.white, fontSize: 18),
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
                        .copyWith(color: Colors.white, fontSize: 18),
                  ),
                ),
                decoration: const BoxDecoration(
                    color: Color(0xFFFC2222),
                    borderRadius: BorderRadius.all(Radius.circular(4))),
              )
            ]
          ],
        ),
        decoration: BoxDecoration(
            color: Color(0xFF848D9C),
            borderRadius: BorderRadius.all(Radius.circular(4))),
      ),
    );
  }
}
