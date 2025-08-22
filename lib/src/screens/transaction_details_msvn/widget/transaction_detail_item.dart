import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/orderHistory/widget/constant.dart';
import 'package:msvn/src/screens/transaction_details_msvn/model/transaction_detail_model.dart';
import 'package:msvn/src/widgets/constants.dart';

class TransactionDetailItem extends StatefulWidget {
  TransactionDetailModel transactionDetailModel;
  Function()? onTap;
  bool isTopLine;
  TransactionDetailItem(
      {super.key,
      required this.transactionDetailModel,
      this.onTap,
      required this.isTopLine});

  @override
  State<TransactionDetailItem> createState() => _TransactionDetailItemState();
}

class _TransactionDetailItemState extends State<TransactionDetailItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: widget.isTopLine
                ? BorderSide(
                    width: 0.5,
                    color: ColorConstants().blue1MBKE,
                  )
                : BorderSide.none,
            bottom: BorderSide(
              width: 0.5,
              color: ColorConstants().blue1MBKE,
            ),
          ),
        ),
        child: Column(children: [
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    widget.transactionDetailModel.symbol,
                    style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: appBarSize,
                        color: ColorConstants().white1MBKE),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    LocaleKeys.sell.tr(),
                    style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: appBarSize, color: ColorConstants().red1MBKE),
                  ),
                ],
              ),
              buildStatusBar(widget.transactionDetailModel.orderStatus),
            ],
          ),
          SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                DateFormat('dd/MM/yyyy')
                    .format(widget.transactionDetailModel.date)
                    .toString(),
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize, color: ColorConstants().grey14MBKE),
              ),
              Row(
                children: [
                  Text(
                    LocaleKeys.value.tr() + ":",
                    style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize, color: ColorConstants().grey14MBKE),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    widget.transactionDetailModel.value.convertNumberUS(),
                    style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize, color: ColorConstants().white1MBKE),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          if (widget.transactionDetailModel.select) ...[
            Padding(
              padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
              child: Column(children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.Matched_volume.tr(),
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().grey14MBKE),
                    ),
                    Text(
                      widget.transactionDetailModel.matchingVolume
                          .convertNumberUS(),
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().white1MBKE),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.priceMatch.tr(),
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().grey14MBKE),
                    ),
                    Text(
                      (widget.transactionDetailModel.matchingPrice / 1000)
                          .convertDoubleNumberUS(),
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().white1MBKE),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.Fee_Tax.tr(),
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().grey14MBKE),
                    ),
                    Text(
                      widget.transactionDetailModel.securitiesSalesTax
                          .convertNumberUS(),
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().white1MBKE),
                    ),
                  ],
                )
              ]),
            ),
          ],
          SizedBox(
            height: 10,
          ),
          Container(
            width: double.infinity,
            height: 0.3,
            color: ColorConstants().blue1MBKE,
          ),
        ]),
      ),
    );
  }

  Widget buildStatusBar(
    String orderStatus,
  ) {
    return Container(
      padding: EdgeInsets.all(1.5),
      width: 150,
      height: 24,
      decoration: BoxDecoration(
        color: ColorConstants().grey18MBKE.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: checkColor(orderStatus) == ColorConstants().blue1MBKE
                  ? checkRate(widget.transactionDetailModel.volume,
                          widget.transactionDetailModel.matchingVolume, 150)
                      .toDouble()
                  : 150,
              height: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: checkColor(orderStatus),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Text(
              checkStatus(orderStatus),
              style: GlobalStyles2.normalStyle.copyWith(
                fontSize: textSize - 1,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
