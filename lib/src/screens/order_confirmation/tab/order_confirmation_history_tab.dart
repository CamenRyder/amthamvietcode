import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/order_confirmation/model/order_confirmation_model.dart';
import 'package:msvn/src/screens/order_confirmation/widget/dialog_time.dart';
import 'package:msvn/src/screens/order_confirmation/widget/item_confirmation.dart';
import 'package:msvn/src/screens/order_confirmation/widget/textFielSearch.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/dialog_calendart.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/order_confirm/bloc/screen_interaction/screen_interaction_bloc_public.dart';
import 'package:shared/modules/order_confirm/model/order_confirm_history_response.dart';
import 'package:shared/modules/order_confirm/model/order_confirmation_view_model.dart';

class OrderConfirmationHistory extends StatefulWidget {
  bool isLoading;
  DateTime fromDate;
  DateTime toDate;
  OrderConfirmBloc orderConfirmBloc;
  Function()? onTap;
  String accountNo;
  OrderConfirmHistoryResponse? orderConfirmHistoryResponse;
  List<OrderConfirmationViewModel> listOrderConfirmationHistory;
  TextEditingController searchHistoryController;
  String side;

  OrderConfirmationHistory(
      {super.key,
      required this.isLoading,
      required this.fromDate,
      required this.toDate,
      required this.onTap,
      required this.accountNo,
      required this.orderConfirmHistoryResponse,
      required this.orderConfirmBloc,
      required this.listOrderConfirmationHistory,
      required this.searchHistoryController,
      required this.side});

  @override
  State<OrderConfirmationHistory> createState() =>
      _OrderConfirmationHistoryState();
}

class _OrderConfirmationHistoryState extends State<OrderConfirmationHistory> {
  List<OrderConfirmationViewModel> listSelecet = [];

  DateTime viewFromDate = DateTime.now();
  DateTime viewToDate = DateTime.now();

  var focusNode = FocusNode();

  bool conditionDateTime(DateTime frDate, DateTime tDate) {
    var now = DateTime.now();
    var minDate = DateTime(tDate.year, tDate.month - 3, tDate.day);

    if (frDate.compareTo(DateTime.now()) > 0 ||
        tDate.compareTo(DateTime.now()) > 0) {
      // setState(() {
      //   widget.frDate = viewFromDate;
      //   widget.tDate = viewToDate;
      // });
      showErrorAlertBVSC(context, LocaleKeys.ECI381.tr(), null, () {});

      return false;
    } else if (frDate.compareTo(tDate) > 0) {
      showErrorAlertBVSC(context, LocaleKeys.ECI337.tr(), null, () {});
      return false;
    }
    if (frDate.compareTo(minDate) < 0) {
      //mở khi qua BVSC
      // showErrorAlertBVSC(context, LocaleKeys.ECI380_2.tr(), null, () {});
      return false;
    } else if (frDate.compareTo(tDate) > 0) {
      showErrorAlertBVSC(context, LocaleKeys.ECI251.tr(), null, () {});
      return false;
    } else {
      return true;
    }
  }

  String convertDateDateTime(DateTime time) {
    if (langId.trim() == "1") {
      return DateFormat("dd/MM/yyyy").format(time).toString();
    } else {
      return DateFormat("MM/dd/yyyy").format(time).toString();
    }
  }

  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  void _onRefresh() async {
    _getHistory(widget.fromDate, widget.toDate,
        widget.searchHistoryController.text, side);
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (widget.orderConfirmBloc.state is OrderConfirmInitial) {
      } else {
        timer.cancel();
        _refreshController.refreshCompleted();
      }
    });
  }

  late ScreenInteractionBloc screenInteractionBloc;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    screenInteractionBloc = OrderConfirmController().screenInteractionBloc;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print("duy");
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: SmartRefresher(
          enablePullDown: true,
          enablePullUp: false,
          controller: _refreshController,
          onRefresh: _onRefresh,
          child: Column(
            children: [
              BlocBuilder<OrderConfirmBloc, OrderConfirmState>(
                  bloc: widget.orderConfirmBloc,
                  builder: (BuildContext context, OrderConfirmState state) {
                    return Container(
                      width: double.infinity,
                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          //lọc từ ngày
                          Expanded(
                            child: Container(
                              // height: 40,
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              width: GetSize().getWidth(context) * 0.7,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Theme.of(context).shadowColor,
                              ),
                              child: Theme(
                                data: Theme.of(context).copyWith(
                                    textSelectionTheme: TextSelectionThemeData(
                                        selectionColor: Colors.blue)),
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  decoration: BoxDecoration(
                                      color: Theme.of(context).shadowColor,
                                      borderRadius: BorderRadius.circular(14)),
                                  child: TextField(
                                    onChanged: (value) {
                                      // filterHistory(status, type);
                                      _getHistory(widget.fromDate,
                                          widget.toDate, value, side);
                                      setState(() {
                                        searchNormal =
                                            widget.searchHistoryController.text;
                                      });
                                    },
                                    onEditingComplete: () {
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();
                                      // filterHistory(status, type);
                                      setState(() {
                                        searchNormal =
                                            widget.searchHistoryController.text;
                                      });
                                      _getHistory(widget.fromDate,
                                          widget.toDate, searchNormal, side);
                                    },
                                    style: GlobalStyles2.normalStyle.copyWith(
                                      color: Theme.of(context).primaryColorDark,
                                      fontSize: titleSize,
                                    ),
                                    controller: widget.searchHistoryController,
                                    cursorColor:
                                        Theme.of(context).primaryColorDark,
                                    decoration: InputDecoration(
                                      labelStyle:
                                          GlobalStyles2.normalStyle.copyWith(
                                        fontSize: textSize,
                                        color:
                                            Theme.of(context).primaryColorDark,
                                      ),
                                      hintText: LocaleKeys.searchIdStock.tr(),
                                      hintStyle:
                                          GlobalStyles2.normalStyle.copyWith(
                                        color: ColorConstants().grey1IDP,
                                        fontSize: titleSize,
                                      ),
                                      border: InputBorder.none,
                                      icon: GestureDetector(
                                        onTap: () {
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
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
                                      suffixIconConstraints:
                                          const BoxConstraints(
                                        maxHeight: 16,
                                        maxWidth: 16,
                                      ),
                                    ),
                                    inputFormatters: [
                                      UpperCaseTextFormatter(),
                                    ],
                                  ),
                                ),

                                // SearchScreen(
                                //     focusNode: focusNode,
                                //     // stockSymbol: '',
                                //     controller: widget.searchController,
                                //     itemSubmitted: (text) {
                                //       orderConfirmGet(widget.fromDate, widget.toDate,
                                //           widget.side, widget.searchController.text);
                                //     })
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 20,
                          ),

                          InkWell(
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (context) => DialogFilter(
                                        side: widget.side,
                                        onTap: (frDate, tDate, side, reset) {
                                          _getHistory(
                                              frDate,
                                              tDate,
                                              widget
                                                  .searchHistoryController.text,
                                              side);
                                        },
                                        frDate: widget.fromDate,
                                        tDate: widget.toDate,
                                      ));
                            },
                            child: Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 15),
                              child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      "assets/images/svg/filter_icon.svg",
                                      color: ColorConstants().mainColor,
                                    ),
                                    Text(
                                      LocaleKeys.Filter.tr(),
                                      style: GlobalStyles2.normalStyle.copyWith(
                                        color: ColorConstants().mainColor,
                                        fontSize: 15,
                                      ),
                                    )
                                  ]),
                              decoration: BoxDecoration(
                                color: Theme.of(context).shadowColor,
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
              SizedBox(
                height: 25,
              ),
              if (widget.isLoading) ...[
                // SizedBox(
                //   height: 10,
                // ),
                Expanded(
                  child: Center(
                      child: Container(
                          color: Colors.transparent, child: LoadIcon())),
                )
              ] else if (widget.isLoading == false &&
                  widget.listOrderConfirmationHistory.length == 0) ...[
                Expanded(
                    child: Text(
                  LocaleKeys.No_data_to_display.tr(),
                  style: TextStyle(fontSize: 15),
                ))
              ] else ...[
                // Expanded(
                //   child: CustomScrollView(
                //     slivers: [
                //       SliverList(
                //           delegate: SliverChildBuilderDelegate(
                //               (context, index) {
                //         return ItemConfirmation(
                //           index: index,
                //           isTopLine: index == 0 ? true : false,
                //           selectAll: false,
                //           initCheck: false,
                //           res: () {},
                //           isChooseCommand: false,
                //           resetScroll: false,
                //           onConfirm: (s) {},
                //           onTap: () {
                //             if (widget.listOrderConfirmationHistory[index]
                //                     .select ==
                //                 false) {
                //               print("duyyyyyyyy");
                //               for (int i = 0;
                //                   i <
                //                       widget
                //                           .listOrderConfirmationHistory.length;
                //                   i++) {
                //                 setState(() {
                //                   widget.listOrderConfirmationHistory[i]
                //                       .select = false;
                //                 });
                //               }
                //             }
                //             setState(() {
                //               widget.listOrderConfirmationHistory[index]
                //                       .select =
                //                   !widget.listOrderConfirmationHistory[index]
                //                       .select;
                //             });
                //           },
                //           onCheck: (check) {
                //             setState(() {
                //               widget.listOrderConfirmationHistory[index].check =
                //                   check;
                //             });
                //           },
                //           orderConfirmationModel:
                //               widget.listOrderConfirmationHistory[index],
                //           selectCommand: false,
                //           screenInteractionBloc: screenInteractionBloc,
                //         );
                //       },
                //               childCount:
                //                   widget.listOrderConfirmationHistory.length))
                //     ],
                //   ),
                // ),
                for (int index = 0;
                    index < widget.listOrderConfirmationHistory.length;
                    index++)
                  ItemConfirmation(
                    index: index,
                    isTopLine: index == 0 ? true : false,
                    selectAll: false,
                    initCheck: false,
                    res: () {},
                    isChooseCommand: false,
                    resetScroll: false,
                    onConfirm: (s) {},
                    onTap: () {
                      if (widget.listOrderConfirmationHistory[index].select ==
                          false) {
                        print("duyyyyyyyy");
                        for (int i = 0;
                            i < widget.listOrderConfirmationHistory.length;
                            i++) {
                          setState(() {
                            widget.listOrderConfirmationHistory[i].select =
                                false;
                          });
                        }
                      }
                      setState(() {
                        widget.listOrderConfirmationHistory[index].select =
                            !widget.listOrderConfirmationHistory[index].select;
                      });
                    },
                    onCheck: (check) {
                      setState(() {
                        widget.listOrderConfirmationHistory[index].check =
                            check;
                      });
                    },
                    orderConfirmationModel:
                        widget.listOrderConfirmationHistory[index],
                    selectCommand: false,
                    screenInteractionBloc: screenInteractionBloc,
                  )
              ]
            ],
          ),
        ),
      ),
    );
  }

  _getHistory(DateTime frDate, DateTime tDate, String symbol, String side) {
    widget.orderConfirmBloc.add(OrderConfirmGetHistory(
        accountNo: accountNo,
        fromDate: convertDateTimetoString(frDate),
        toDate: convertDateTimetoString(tDate),
        page: 1,
        side: side,
        symbol: symbol,
        orderStatus: "-1",
        isBVSC: false));
  }

  resetAllStatus() {
    for (int i = 0; i < widget.listOrderConfirmationHistory.length; i++) {
      widget.listOrderConfirmationHistory[i].select = false;
    }
    setState(() {
      widget.listOrderConfirmationHistory;
    });
  }
}
