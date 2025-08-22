import 'dart:async';
import 'dart:ui';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/orderHistory/widget/card/order_history_card.dart';
import 'package:msvn/src/screens/orderHistory/widget/filter/build_filter_normal_order.dart';
import 'package:msvn/src/utils/index_list_state_.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/order_history/bloc/order_history_bloc.dart';
import 'package:shared/modules/order_history/model/order_history_model.dart';

class OrderHistory extends StatefulWidget {
  OrderHistoryBloc orderHistoryBloc;
  OrderHistory({required this.orderHistoryBloc});
  @override
  State<OrderHistory> createState() => _OrderHistoryState();
}

class _OrderHistoryState extends State<OrderHistory>
    with TickerProviderStateMixin {
  TextEditingController textcontroller = TextEditingController();
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  List<OrderHistoryModel> data = [];
  List<OrderHistoryModel> showList = [];
  num buyValue = -1;
  num sellValue = -1;
  bool isLoad = false;
  int openIndex = -1;
  int status = -1;
  String type = "";
  void resetIndex() async {
    await Provider.of<IndexListState>(context, listen: false)
        .updateIndexOrderHistory(-1);
  }

  void filterHistory(int status, String type) {
    setState(() {});
    widget.orderHistoryBloc.emit(OrderHistoryBlocInitial());
    widget.orderHistoryBloc.add(
      GetNormalOrderHistory(
        orderStatus: status == -2
            ? -1
            : status == 0
                ? -1
                : status == 11
                    ? 12
                    : status,
        side: type,
      ),
    );
  }

  void searchList() {
    String key = textcontroller.text.toString().toLowerCase();
    setState(() {
      showList = [];
      showList = data.where((element) => element.symbol!.contains(key)).toList()
          as List<OrderHistoryModel>;
      buyValue = 0;
      sellValue = 0;
      for (var element in showList) {
        if (element.side == "B") {
          buyValue += int.parse(element.matchedValue.toString());
        } else {
          sellValue += int.parse(element.matchedValue.toString());
        }
      }
    });
  }

  void _onRefresh() async {
    filterHistory(status, type);
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (widget.orderHistoryBloc.state is OrderHistoryBlocInitial) {
      } else {
        timer.cancel();
        _refreshController.refreshCompleted();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    widget.orderHistoryBloc = OrderHistoryBloc()
      ..add(
        GetNormalOrderHistory(
          orderStatus: statusOrderHistory == -2 ? -1 : statusOrderHistory,
          side: side,
        ),
      );
    textcontroller.text = searchNormal;
    searchList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      child: Column(children: [
        Container(
          child: BlocBuilder<OrderHistoryBloc, OrderHistoryBlocState>(
            bloc: widget.orderHistoryBloc,
            builder: (context, state) {
              Future.microtask(() {
                if (state is OrderHistoryBlocInitial) {
                  setState(() {
                    isLoad = true;
                    data = [];
                    showList = [];
                    buyValue = 0;
                    sellValue = 0;
                  });
                }
                if (state is NormalOrderHistory) {
                  setState(() {
                    data = state.listOrderHistory;
                    showList = state.listOrderHistory;
                    buyValue = state.amountBuy;
                    sellValue = state.amountSell;
                  });
                  searchList();
                  isLoad = false;
                } else if (state is OrderHistoryError) {
                  setState(() {
                    data = [];
                    showList = [];
                    buyValue = 0;
                    sellValue = 0;
                  });
                  searchList();
                  isLoad = false;
                  if (state.retCode == "9") {
                    MethodChannel _channel;
                    _channel = const MethodChannel('multiple-flutters');
                    _channel.invokeMethod<void>("turnBack");
                  }
                }
              });

              return Container();
            },
          ),
        ),
        Column(
          children: [
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Search
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                          color: Theme.of(context).shadowColor,
                          borderRadius: BorderRadius.circular(14)),
                      child: TextField(
                        onChanged: (value) {
                          filterHistory(status, type);
                          setState(() {
                            searchNormal = textcontroller.text;
                          });
                        },
                        onEditingComplete: () {
                          FocusManager.instance.primaryFocus?.unfocus();
                          filterHistory(status, type);
                          setState(() {
                            searchNormal = textcontroller.text;
                          });
                        },
                        style: GlobalStyles2.normalStyle.copyWith(
                          color: Theme.of(context).primaryColorDark,
                          fontSize: titleSize,
                        ),
                        controller: textcontroller,
                        cursorColor: Theme.of(context).primaryColorDark,
                        decoration: InputDecoration(
                          labelStyle: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize,
                            color: Theme.of(context).primaryColorDark,
                          ),
                          hintText: LocaleKeys.searchIdStock.tr(),
                          hintStyle: GlobalStyles2.normalStyle.copyWith(
                            color: ColorConstants().grey1IDP,
                            fontSize: titleSize,
                          ),
                          border: InputBorder.none,
                          icon: GestureDetector(
                            onTap: () {
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                            child: SvgPicture.asset(
                              'assets/images/svg/search.svg',
                              color: ColorConstants().grey1IDP,
                            ),
                          ),
                          // suffixIcon: SvgPicture.asset(
                          //   'assets/images/svg/microphone.svg',
                          //   color: ColorConstants().grey1IDP,
                          // ),
                          suffixIconConstraints: const BoxConstraints(
                            maxHeight: 16,
                            maxWidth: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  //
                  const SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      showFilter(context);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 15),
                      decoration: BoxDecoration(
                        color: Theme.of(context).shadowColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              "assets/images/svg/filter_icon.svg",
                              color: ColorConstants.yellow2MBKED,
                            ),
                            Text(
                              LocaleKeys.Filter.tr(),
                              style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants.yellow2MBKED,
                                fontSize: 15,
                              ),
                            )
                          ]),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            //
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocaleKeys.Matching_buying_value.tr(),
                        style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().grey15MBKE,
                        ),
                        softWrap: true,
                        maxLines: 2,
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5),
                        child: buyValue == -1
                            ? Container()
                            : Text(
                                processNumber(buyValue.toString()),
                                style: GlobalStyles2.normalStyle.copyWith(
                                  fontSize: appBarSize,
                                  color: Theme.of(context).primaryColorDark,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 30,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocaleKeys.Matching_selling_value.tr(),
                        style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().grey15MBKE,
                        ),
                        softWrap: true,
                        maxLines: 2,
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5),
                        child: sellValue == -1
                            ? Container()
                            : Text(
                                processNumber(sellValue.toString()),
                                style: GlobalStyles2.normalStyle.copyWith(
                                  fontSize: appBarSize,
                                  color: Theme.of(context).primaryColorDark,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            //
            const SizedBox(
              height: 20,
            ),
          ],
        ),
        Expanded(
          child: showList.length == 0
              ? SmartRefresher(
                  enablePullDown: true,
                  enablePullUp: false,
                  controller: _refreshController,
                  onRefresh: _onRefresh,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(
                        LocaleKeys.No_data_to_display.tr(),
                        style: TextStyle(fontSize: 15),
                      ),
                    ),
                  ),
                )
              : SmartRefresher(
                  enablePullDown: true,
                  enablePullUp: false,
                  controller: _refreshController,
                  onRefresh: _onRefresh,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        for (int i = showList.length - 1; i >= 0; i--)
                          i == 0
                              ? GestureDetector(
                                  onTap: () {},
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          width: 0.5,
                                          color: ColorConstants.yellow2MBKED,
                                        ),
                                      ),
                                    ),
                                    child: OrderHistoryCard(
                                      index: i,
                                      item: showList[i],
                                    ),
                                  ),
                                )
                              : OrderHistoryCard(
                                  index: i,
                                  item: showList[i],
                                )
                      ],
                    ),
                  ),
                ),
        ),
      ]),
    );
  }

  Future<dynamic> showFilter(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return BuildFilterNormalOrder();
        }).then((value) {
      if (value.length == 2) {
        filterHistory(value[0], value[1]);
        setState(() {
          status = value[0];
          type = value[1];
        });
        print(value);
      }
    });
  }
}
