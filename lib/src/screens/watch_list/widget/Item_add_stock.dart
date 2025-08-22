import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/watch_list/model/add_stock_view_model.dart';
import 'package:msvn/src/widgets/constants.dart';

class ItemAddStock extends StatefulWidget {
  AddStockViewModel addStockViewModel;
  Function() onTap;
  ItemAddStock(
      {super.key, required this.addStockViewModel, required this.onTap});

  @override
  State<ItemAddStock> createState() => _ItemAddStockState();
}

class _ItemAddStockState extends State<ItemAddStock> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.addStockViewModel.symbol,
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: appBarSize,
                        color: ColorConstants().white1MBKE),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    widget.addStockViewModel.fullName,
                    maxLines: 3,
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: textSize, color: ColorConstants().grey1MBKE),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 5,
            ),
            widget.addStockViewModel.isCheck
                ? Icon(
                    Icons.check,
                    color: ColorConstants().mainColor,
                    size: 20,
                  )
                : Icon(
                    Icons.add_sharp,
                    color: Colors.white,
                    size: 20,
                  )
          ],
        ),
      ),
    );
  }
}
