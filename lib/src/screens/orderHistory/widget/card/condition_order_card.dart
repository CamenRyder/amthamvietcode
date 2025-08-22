import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/orderHistory/taps/detail_order_history.dart';
import 'package:msvn/src/screens/orderHistory/widget/constant.dart';
import 'package:msvn/src/utils/index_list_state_.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:provider/provider.dart';
import 'package:shared/modules/order_history/model/order_history_model.dart';

class ConditionOrderCard extends StatefulWidget {
  OrderHistoryModel item;
  final int index;
  ConditionOrderCard({required this.item, required this.index});

  @override
  State<ConditionOrderCard> createState() => _ConditionOrderCardState();
}

class _ConditionOrderCardState extends State<ConditionOrderCard> {
  Widget _renderWidget1() {
    return Container(
      key: Key('first'),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            width: 0.5,
            color: ColorConstants.yellow2MBKED,
          ),
          bottom: BorderSide(
            width: 0.5,
            color: ColorConstants.yellow2MBKED,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Column(
        children: [
          //Row 1
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(
                      widget.item.symbol!,
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: Theme.of(context).primaryColorDark,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  Text(
                    widget.item.side == "B"
                        ? LocaleKeys.Buy.tr()
                        : LocaleKeys.Sell.tr(),
                    style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: ColorConstants.green1MBKED,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Container(
                width: 124,
                height: 20,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(
                      width: 1.5,
                      color: ColorConstants().grey18MBKE.withOpacity(0.8)),
                  color: checkColor(widget.item.orderStatus!),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  checkStatus(widget.item.orderStatus!),
                  style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize - 1,
                    color: Colors.white,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          //Row 2
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Lệnh ###",
                style: GlobalStyles2.normalStyle.copyWith(
                  fontSize: textSize,
                  color: ColorConstants().grey14MBKE,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Text(
                      "${LocaleKeys.Order.tr()}:",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize - 1,
                        color: ColorConstants().grey20MBKE,
                      ),
                    ),
                  ),
                  Text(
                    "${processNumber(widget.item.volume.toString())}x${(widget.item.price! / 1000).toString()}",
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize,
                      color: Theme.of(context).primaryColorDark,
                    ),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _renderWidget2() {
    return Container(
      key: Key('second'),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            width: 0.5,
            color: ColorConstants.yellow2MBKED,
          ),
          bottom: BorderSide(
            width: 0.5,
            color: ColorConstants.yellow2MBKED,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Column(
        children: [
          Column(
            children: [
              //Row 1
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(
                          widget.item.symbol!,
                          style: GlobalStyles2.normalStyle.copyWith(
                              fontSize: textSize,
                              color: Theme.of(context).primaryColorDark,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                      Text(
                        widget.item.side == "B"
                            ? LocaleKeys.Buy.tr()
                            : LocaleKeys.Sell.tr(),
                        style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize,
                            color: ColorConstants.green1MBKED,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Container(
                    width: 124,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(
                          width: 1.5,
                          color: ColorConstants().grey18MBKE.withOpacity(0.8)),
                      color: checkColor(widget.item.orderStatus!),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      checkStatus(widget.item.orderStatus!),
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize - 1,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              //Row 2
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Lệnh ###",
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize,
                      color: ColorConstants().grey14MBKE,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Text(
                          "${LocaleKeys.Order.tr()}:",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize - 1,
                            color: ColorConstants().grey20MBKE,
                          ),
                        ),
                      ),
                      Text(
                        "${processNumber(widget.item.volume.toString())}x${(widget.item.price! / 1000).toString()}",
                        style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: Theme.of(context).primaryColorDark,
                        ),
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
          //Row 3
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.Root_Order_ID.tr(),
              text: widget.item.orderId ?? "",
            ),
          ),
          //Row 4
          BuildRow(
            title: LocaleKeys.Available_from_date.tr(),
            text: "###",
          ),
          //Row 5
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.Available_to_date.tr(),
              text: "#",
            ),
          ),
          //Row 6
          BuildRow(
            title: LocaleKeys.market.tr(),
            text: checkMarket(widget.item.market ?? ""),
          ),
          //Row 7
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.channel.tr(),
              text: widget.item.channel ?? "###",
            ),
          ),
          //Row 8
          BuildRow(
            title: LocaleKeys.Error_desc.tr(),
            text: "###",
          ),
          //Row 9
          Padding(
            padding: EdgeInsets.only(top: 5),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => DetailOrderHistory()));
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    LocaleKeys.Order_detail.tr(),
                    style: GlobalStyles2.normalStyle.copyWith(
                      color: ColorConstants.yellow2MBKED,
                      fontSize: textSize - 1,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: ColorConstants.yellow2MBKED,
                    size: textSize - 1,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Consumer<IndexListState>(
        builder: (context, value, child) => GestureDetector(
          onTap: () async {
            await Provider.of<IndexListState>(context, listen: false)
                .updateIndexConditionOrder(widget.index);
          },
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 100),
            reverseDuration: const Duration(milliseconds: 1),
            switchInCurve: Curves.fastLinearToSlowEaseIn,
            switchOutCurve: Curves.slowMiddle,
            transitionBuilder: (Widget child, Animation<double> animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            layoutBuilder:
                (Widget? currentChild, List<Widget> previousChildren) {
              return Column(
                children: <Widget>[
                  ...previousChildren,
                  if (currentChild != null) currentChild,
                ],
              );
            },
            child: widget.index == indexConditionOrder
                ? _renderWidget2()
                : _renderWidget1(),
          ),
        ),
      ),
    );
  }
}
