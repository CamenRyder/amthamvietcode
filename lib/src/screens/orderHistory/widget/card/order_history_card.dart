import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/orderHistory/widget/constant.dart';
import 'package:msvn/src/utils/index_list_state_.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:provider/provider.dart';
import 'package:shared/modules/order_history/model/order_history_model.dart';

class OrderHistoryCard extends StatefulWidget {
  int index;
  OrderHistoryModel item;
  OrderHistoryCard({required this.item, required this.index});

  @override
  State<OrderHistoryCard> createState() => _OrderHistoryCardState();
}

class _OrderHistoryCardState extends State<OrderHistoryCard> {
  int _widgetId = 1;
  String price = "";

  void _updateWidget() {
    setState(() {
      _widgetId = _widgetId == 1 ? 2 : 1;
    });
  }

  Widget _renderWidget1() {
    return Container(
      key: Key('first'),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            width: 0.5,
            color: ColorConstants.yellow2MBKED,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Column(
        children: [
          //ROW 1
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 90,
                    child: Text(
                      widget.item.symbol!.toUpperCase(),
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: appBarSize,
                        color: Theme.of(context).primaryColorDark,
                      ),
                    ),
                  ),
                  Text(
                    widget.item.side == "B"
                        ? LocaleKeys.Buy.tr()
                        : LocaleKeys.Sell.tr(),
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: appBarSize,
                      color: widget.item.side == "B"
                          ? ColorConstants.green1MBKED
                          : ColorConstants().red3MBKE,
                    ),
                  ),
                ],
              ),
              buildStatusBar(widget.item.orderStatus!)
            ],
          ),
          SizedBox(
            height: 5,
          ),
          //ROW 2
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: Text(
                      "${LocaleKeys.Order.tr()}:",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize - 1,
                        color: ColorConstants().grey15MBKE,
                      ),
                    ),
                  ),
                  Text(
                    "${processNumber(widget.item.volume.toString())}x$price",
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize,
                      color: ColorConstants().grey15MBKE,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: Text(
                      "${LocaleKeys.matched.tr()}:",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize - 1,
                        color: ColorConstants().grey15MBKE,
                      ),
                    ),
                  ),
                  Text(
                    widget.item.matchVolume == 0
                        ? "0"
                        : "${processNumber(widget.item.matchVolume.toString())}x${(widget.item.matchPrice! / 1000).toString()}",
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
              width: checkColor(orderStatus) == ColorConstants.yellow2MBKED
                  ? checkRate(
                          widget.item.volume!, widget.item.matchVolume!, 146)
                      .toDouble()
                  : 146,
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

  Widget _renderWidget2() {
    return Container(
      key: Key('second'),
      child: Column(
        children: [
          //ROW 3
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: BuildRow(
              title: LocaleKeys.order_Type.tr(),
              text: "",
            ),
          ),
          //ROW 4
          BuildRow(
              title: LocaleKeys.matched_Price.tr(),
              text: (widget.item.matchPrice! / 1000).toString()),
          //ROW 5
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.Matched_volume.tr(),
              text: processNumber(widget.item.matchVolume.toString()),
            ),
          ),
          //ROW 6
          BuildRow(
            title: LocaleKeys.Matched_price.tr(),
            text: processNumber(widget.item.matchedValue.toString()),
          ),
          //ROW 7
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.Fee_Tax.tr(),
              text: processNumber(
                  (widget.item.fee! + widget.item.tax!).toString()),
            ),
          ),
          //ROW 8
          BuildRow(
            title: LocaleKeys.market.tr(),
            text: checkMarket(widget.item.market!),
          ),
          //ROW 9
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
                title: LocaleKeys.channel.tr(), text: widget.item.channelText!),
          ),
          //ROW 10
          BuildRow(
            title: LocaleKeys.Root_Order_ID.tr(),
            text: widget.item.orderId!,
          ),
          const SizedBox(
            height: 5,
          ),
          // //ROW 11
          // BuildRow(
          //   title: LocaleKeys.Date.tr(),
          //   text: convertDate(widget.item.orderDate!),
          // ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      price = widget.item.price != 0
          ? (widget.item.price! / 1000).toString()
          : checkPrice(widget.item.conditionPrice!, widget.item.market!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: Consumer<IndexListState>(
          builder: (context, value, child) => GestureDetector(
            onTap: () async {
              await Provider.of<IndexListState>(context, listen: false)
                  .updateIndexOrderHistory(widget.index);
            },
            child: Column(
              children: [
                _renderWidget1(),
                AnimatedSizeAndFade(
                  fadeDuration: const Duration(milliseconds: 300),
                  sizeDuration: const Duration(milliseconds: 300),
                  child: widget.index != indexOrderHistory
                      ? Container()
                      : _renderWidget2(),
                ),
              ],
            ),
          ),
        ));
  }
}
