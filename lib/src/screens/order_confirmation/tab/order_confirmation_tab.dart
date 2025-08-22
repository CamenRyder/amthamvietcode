import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/order_confirmation/widget/dialog_pin.dart';
import 'package:msvn/src/screens/order_confirmation/widget/dialog_success.dart';
import 'package:msvn/src/screens/order_confirmation/widget/dialog_time.dart';
import 'package:msvn/src/screens/order_confirmation/widget/item_confirmation.dart';
import 'package:msvn/src/screens/order_confirmation/widget/textFielSearch.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/modules/order_confirm/bloc/screen_interaction/screen_interaction_bloc_public.dart';
import 'package:shared/modules/order_confirm/model/order_confirm_response.dart';
import 'package:shared/modules/order_confirm/model/order_confirmation_view_model.dart';

class OrderConfirmationTab extends StatefulWidget {
  bool isLoading;
  String accountNo;
  DateTime fromDate;
  DateTime toDate;
  String side;
  TextEditingController searchController;
  OrderConfirmBloc orderConfirmBloc;
  OrderConfirmResponse? orderConfirmResponse;
  List<OrderConfirmationViewModel> listOrderConfirmation;

  bool isIpad;
  OrderConfirmationTab(
      {super.key,
      required this.isLoading,
      required this.fromDate,
      required this.toDate,
      required this.side,
      required this.accountNo,
      required this.orderConfirmBloc,
      this.orderConfirmResponse,
      required this.listOrderConfirmation,
      required this.searchController,
      required this.isIpad});

  @override
  State<OrderConfirmationTab> createState() => _OrderConfirmationTabState();
}

class _OrderConfirmationTabState extends State<OrderConfirmationTab> {
  var focusNode = FocusNode();
  bool selectCommand = false;
  bool selectAll = false;
  bool isPerformingDialog = false;
  late ScreenInteractionBloc screenInteractionBloc;
  // getListOrderConfimation() {
  //   List<OrderConfirmationViewModel> list = [];
  //   for (int i = 0; i < widget.orderConfirmResponse!.result!.length; i++) {
  //     OrderConfirmItem data = widget.orderConfirmResponse!.result![i];

  //     list.add(OrderConfirmationViewModel(
  //         id: data.coreId ?? "1",
  //         symbol: data.secSymbol ?? "",
  //         type: data.side == "B" ? StockOrderType.BUY : StockOrderType.SELL,
  //         date: convertStringtoDateTime(data.transDate ?? "")!,
  //         volumn: data.volume ?? 0,
  //         price: data.price ?? 0,
  //         channel: data.channelText ?? "",
  //         market: data.market ?? "",
  //         select: false,
  //         check: false));
  //   }
  //   return list;
  // }

  List<OrderConfirmationViewModel> listSelecet = [];
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  void _onRefresh() async {
    orderConfirmGet(widget.fromDate, widget.toDate, widget.side,
        widget.searchController.text);
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (widget.orderConfirmBloc.state is OrderConfirmInitial) {
      } else {
        timer.cancel();
        _refreshController.refreshCompleted();
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    screenInteractionBloc = OrderConfirmController().screenInteractionBloc;
    screenInteractionBloc.emit(ScreenInteractionCheckDone(list: []));
    focusNode.addListener(() {
      print("focusNode.hasFocus: " + focusNode.hasFocus.toString());
      if (focusNode.hasFocus == false) {
        orderConfirmGet(widget.fromDate, widget.toDate, widget.side,
            widget.searchController.text);
      }
    });
    if (widget.orderConfirmResponse != null) {
      if (widget.orderConfirmResponse!.result != null) {
        setState(() {
          // listTest = getListOrderConfimation();
        });
      }
    }
    super.initState();
  }

  bool isSubmit = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print("duy");
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: BlocListener<OrderConfirmBloc, OrderConfirmState>(
          bloc: widget.orderConfirmBloc,
          listener: (BuildContext context, OrderConfirmState state) {
            print("state: " + state.toString());
            if (state is OrderConfirmInitial) {
              setState(() {
                isPerformingDialog = false;
              });
            }
            if (state is OrderConfirmSignOrderListDone) {
              setState(() {
                isSubmit = false;
                isPerformingDialog = true;
              });
              showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) {
                    return DialogPin1(
                      accountNo: widget.accountNo,
                      list: state.listSelecet,
                      contractNo: state.contractNo,
                      otpType: state.otpType,
                      otpTypeText: state.otpTypeText,
                      title: "title",
                      pinSave: state.pinSave,
                      onTabCancel: () {
                        setState(() {
                          selectCommand = false;
                          selectAll = false;
                          listSelecet = [];
                          screenInteractionBloc
                              .emit(ScreenInteractionCheckDone(list: []));
                        });
                      },
                    );
                  });

              widget.orderConfirmBloc.emit(OrderConfirmInitial());
            }

            if (state is OrderConfirmCodeDone) {
              Navigator.pop(context);
              showDialog(
                  context: context,
                  builder: (context) {
                    return DialogSuccess(
                      list: listSelecet,
                      onTabDone: () {
                        setState(() {
                          listSelecet = [];
                        });
                        print("bấm done");
                        Navigator.pop(context);
                        widget.orderConfirmBloc.add(OrderConfirmGet(
                            accountNo: widget.accountNo,
                            fromDate: convertDateTimetoString(widget.fromDate),
                            toDate: convertDateTimetoString(widget.toDate),
                            page: 1,
                            symbol: "",
                            side: widget.side,
                            orderStatus: "-1",
                            isBVSC: false));
                        // Navigator.pushAndRemoveUntil(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) =>
                        //             OrderConfirmationProvider(
                        //               isIpad: widget.isIpad,
                        //             )),
                        //     (route) => true);
                        // listSelecet = [];
                        // for (int i = 0;
                        //     i < widget.listOrderConfirmation.length;
                        //     i++) {
                        //   setState(() {
                        //     widget.listOrderConfirmation[i].check =
                        //         false;
                        //   });
                        // }
                      },
                    );
                  });
            }
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SmartRefresher(
              enablePullDown: true,
              enablePullUp: false,
              controller: _refreshController,
              onRefresh: _onRefresh,
              child: Scaffold(
                  resizeToAvoidBottomInset: false,
                  body: Stack(
                    children: [
                      if (isSubmit) ...[
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                            height: GetSize().getHeight(context),
                            width: GetSize().getWidth(context),
                            color: Colors.transparent,
                            child: Center(child: LoadIcon()))
                      ],
                      Column(
                        children: [
                          Row(children: [
                            Expanded(
                                child: SearchScreen(
                                    focusNode: focusNode,
                                    // stockSymbol: '',
                                    controller: widget.searchController,
                                    itemSubmitted: (text) {
                                      orderConfirmGet(widget.fromDate,
                                          widget.toDate, widget.side, text);
                                    })),
                            SizedBox(
                              width: 20,
                            ),
                            InkWell(
                              onTap: () {
                                showDialog(
                                    context: context,
                                    builder: (context) => DialogFilter(
                                          frDate: widget.fromDate,
                                          tDate: widget.toDate,
                                          side: widget.side,
                                          onTap:
                                              (frDate, tDate, side, onReset) {
                                            print("onreset: " +
                                                onReset.toString());
                                            setState(() {
                                              if (onReset) {
                                                widget.searchController.text =
                                                    "";
                                              }
                                              widget.fromDate = frDate;
                                              widget.toDate = tDate;
                                            });
                                            orderConfirmGet(frDate, tDate, side,
                                                widget.searchController.text);
                                          },
                                          // rightBloc: widget.rightBloc,
                                        )).then((value) {
                                  setState(() {});
                                });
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
                                        style:
                                            GlobalStyles2.normalStyle.copyWith(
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
                            SizedBox(
                              height: 10,
                            ),
                          ]),
                          if (widget.isLoading) ...[
                            // SizedBox(
                            //   height: 10,
                            // ),
                            Expanded(child: Center(child: LoadIcon()))
                          ] else ...[
                            if (selectCommand) ...[
                              SizedBox(
                                height: 20,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      // for (int i = 0;
                                      //     i <
                                      //         widget
                                      //             .listOrderConfirmation.length;
                                      //     i++) {
                                      //   setState(() {
                                      //     widget.listOrderConfirmation[i]
                                      //         .check = true;
                                      //   });
                                      // }
                                      addRemoveCommand(null, true);

                                      print(
                                          widget.listOrderConfirmation.length);
                                      setState(() {
                                        widget.listOrderConfirmation;
                                        selectAll = true;
                                      });
                                    },
                                    child: Text(
                                      LocaleKeys.select_all.tr(),
                                      style: GlobalStyles.boldStyle.copyWith(
                                          fontSize: 17,
                                          color: ColorConstants().mainColor,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      setState(() {
                                        selectAll = false;
                                        selectCommand = false;
                                      });
                                      deleteCommand(null, true);
                                      orderConfirmGet(
                                          widget.fromDate,
                                          widget.toDate,
                                          widget.side,
                                          widget.searchController.text);
                                      print(
                                          widget.listOrderConfirmation.length);
                                    },
                                    child: Text(
                                      LocaleKeys.exit_select.tr(),
                                      style: GlobalStyles.boldStyle.copyWith(
                                          fontSize: 16,
                                          color: ColorConstants().mainColor,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  )
                                ],
                              )
                            ],
                            SizedBox(
                              height: 20,
                            ),
                            if (widget.isLoading == false &&
                                widget.listOrderConfirmation.length == 0) ...[
                              Expanded(
                                  child: Text(
                                LocaleKeys.No_data_to_display.tr(),
                                style: TextStyle(fontSize: 15),
                              ))
                            ] else ...[
                              Expanded(
                                child: CustomScrollView(slivers: [
                                  SliverList(
                                      delegate: SliverChildBuilderDelegate(
                                          (context, index) {
                                    screenInteractionBloc
                                        .emit(ScreenInteractionInitial());
                                    screenInteractionBloc.add(
                                        GetScreenInteraction(
                                            list: getCheckList()));
                                    return ItemConfirmation(
                                      index: index,
                                      isTopLine: index == 0 ? true : false,
                                      selectAll: selectAll,
                                      initCheck: widget
                                          .listOrderConfirmation[index].select,
                                      screenInteractionBloc:
                                          screenInteractionBloc,
                                      res: () {
                                        for (int i = 0;
                                            i <
                                                widget.listOrderConfirmation
                                                    .length;
                                            i++) {
                                          setState(() {
                                            widget.listOrderConfirmation[i]
                                                .scroll = false;
                                          });
                                        }
                                      },
                                      resetScroll: widget
                                                  .listOrderConfirmation[index]
                                                  .scroll ==
                                              true
                                          ? false
                                          : true,
                                      onTap: () {
                                        print("ontap");
                                        if (widget.listOrderConfirmation[index]
                                                .select ==
                                            false) {
                                          print("duyyyyyyyy");
                                          for (int i = 0;
                                              i <
                                                  widget.listOrderConfirmation
                                                      .length;
                                              i++) {
                                            setState(() {
                                              widget.listOrderConfirmation[i]
                                                  .select = false;
                                            });
                                          }
                                        }
                                        setState(() {
                                          widget.listOrderConfirmation[index]
                                                  .select =
                                              !widget
                                                  .listOrderConfirmation[index]
                                                  .select;
                                        });
                                      },
                                      onConfirm: (orderConfirmationModel) {
                                        List<OrderConfirmationViewModel> _list =
                                            [orderConfirmationModel];
                                        // addList();
                                        setState(() {
                                          listSelecet = [
                                            orderConfirmationModel
                                          ];
                                        });

                                        _signOrderList(_list);
                                      },
                                      onCheck: (check) {
                                        print("check: " + check.toString());
                                        if (check == true) {
                                          addRemoveCommand(
                                              widget
                                                  .listOrderConfirmation[index],
                                              false);
                                        } else {
                                          deleteCommand(
                                              widget
                                                  .listOrderConfirmation[index],
                                              false);
                                        }
                                      },
                                      orderConfirmationModel:
                                          widget.listOrderConfirmation[index],
                                      selectCommand: selectCommand,
                                    );
                                  },
                                          childCount: widget
                                              .listOrderConfirmation.length)),
                                  SliverList(
                                      delegate: SliverChildListDelegate([]))
                                ]),
                              ),
                            ]
                          ]
                        ],
                      ),
                    ],
                  ),
                  floatingActionButtonLocation:
                      FloatingActionButtonLocation.centerDocked,
                  floatingActionButton: _checkShowButon()
                      ? Container(
                          // margin: EdgeInsets.symmetric(vertical: 10),
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: ColorConstants().mainColor
                              // : ColorConstants().yellowRelease.withOpacity(0.4),
                              ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: selectCommand == false
                                ? () {
                                    setState(() {
                                      selectCommand = true;
                                      orderConfirmGet(
                                          widget.fromDate,
                                          widget.toDate,
                                          widget.side,
                                          widget.searchController.text);
                                    });
                                  }
                                : () {
                                    if (listSelecet.length.toString() == "0") {
                                      setState(() {
                                        selectCommand = false;
                                      });
                                    } else {
                                      _signOrderList(listSelecet);
                                    }
                                  },
                            child: Center(
                                child: TextButton(
                              screenInteractionBloc: screenInteractionBloc,
                              selectCommand: selectCommand,
                            )),
                          ),
                        )
                      : SizedBox()),
            ),
          ),
        ),
      ),
    );
  }

  bool _checkShowButon() {
    if (widget.isLoading == true || widget.listOrderConfirmation.length == 0) {
      return false;
    }
    return true;
  }

  _signOrderList(List<OrderConfirmationViewModel> list) {
    print("run: OrderConfirmSignOrderList");
    if (isPerformingDialog == false) {
      setState(() {
        isSubmit = true;
      });

      widget.orderConfirmBloc.add(OrderConfirmSignOrderList(
          accountNo: getListItem("account", list),
          groupOrderIdList: getListItem("groupOrderIdList", list),
          orderType: getListItem("orderType", list),
          listSymbol: getListItem("listSymbol", list),
          listTransTime: getListItem("listTransTime", list),
          isBVSC: false,
          listSelecet: listSelecet));
    }
  }

  List<String> getListItem(String key, List<OrderConfirmationViewModel> list) {
    List<String> _list = [];
    for (var element in list) {
      switch (key) {
        case "groupOrderIdList":
          _list.add(element.id);
          break;
        case "account":
          _list.add(widget.accountNo);
          break;
        case "none":
          _list.add("");
          break;
        case "orderType":
          _list.add("0");
          break;
        case "listSymbol":
          _list.add(element.symbol);
          break;
        case "listTransTime":
          _list.add(element.transTime);

          break;
        default:
          _list.add(element.id);
          break;
      }
    }
    return _list;
  }

  orderConfirmGet(DateTime fDate, DateTime tDate, String side, String symbol) {
    widget.orderConfirmBloc.add(OrderConfirmGet(
        accountNo: widget.accountNo,
        fromDate: convertDateTimetoString(fDate),
        toDate: convertDateTimetoString(tDate),
        page: 1,
        side: side,
        symbol: symbol,
        orderStatus: "-1",
        isBVSC: false));
  }

  addRemoveCommand(OrderConfirmationViewModel? item, bool isAll) {
    List<String> _list = [];
    if (isAll == true) {
      listSelecet = [];
      listSelecet = widget.listOrderConfirmation;
    } else {
      listSelecet.add(item!);
    }

    for (int i = 0; i < listSelecet.length; i++) {
      _list.add(listSelecet[i].id);
    }
    screenInteractionBloc.emit(ScreenInteractionInitial());
    screenInteractionBloc.emit(ScreenInteractionCheckDone(list: listSelecet));
  }

  deleteCommand(OrderConfirmationViewModel? item, bool isRemove) {
    List<String> _list = [];
    if (isRemove == true) {
      listSelecet = [];
      _list = [];
    } else {
      listSelecet.remove(item);
      for (int i = 0; i < listSelecet.length; i++) {
        _list.add(listSelecet[i].id);
      }
    }
    screenInteractionBloc.emit(ScreenInteractionInitial());
    screenInteractionBloc.emit(ScreenInteractionCheckDone(list: listSelecet));
  }

  List<OrderConfirmationViewModel> getCheckList() {
    List<String> _list = [];
    for (int i = 0; i < listSelecet.length; i++) {
      _list.add(listSelecet[i].id);
    }
    return listSelecet;
  }

  // addList() {
  //   List<String> _list = [];
  //   for (int i = 0; i < widget.listOrderConfirmation.length; i++) {
  //     if (widget.listOrderConfirmation[i].check == true) {
  //       listSelecet.add(widget.listOrderConfirmation[i]);
  //     }
  //   }
  //   for (int i = 0; i < listSelecet.length; i++) {
  //     _list.add(listSelecet[i].id);
  //   }
  //   screenInteractionBloc.emit(ScreenInteractionInitial());
  //   screenInteractionBloc.emit(ScreenInteractionCheckDone(list: _list));
  // }
}

class TextButton extends StatefulWidget {
  ScreenInteractionBloc screenInteractionBloc;
  bool selectCommand;
  TextButton(
      {super.key,
      required this.screenInteractionBloc,
      required this.selectCommand});

  @override
  State<TextButton> createState() => _TextButtonState();
}

class _TextButtonState extends State<TextButton> {
  List<OrderConfirmationViewModel> _listText = [];
  @override
  Widget build(BuildContext context) {
    return BlocListener<ScreenInteractionBloc, ScreenInteractionState>(
      bloc: widget.screenInteractionBloc,
      listener: (BuildContext context, ScreenInteractionState state) {
        print("ScreenInteractionState: " + state.toString());
        if (state is ScreenInteractionCheckDone) {
          setState(() {
            _listText = state.list;
          });
        }
        // if (state is ScreenInteractionCheckDone) {
        //   setState(() {
        //     ischeck = checkValue(listCheck);
        //   });
        // }
      },
      child: Text(
        widget.selectCommand
            ? LocaleKeys.Confirm.tr() +
                " (" +
                _listText.length.convertNumberUS() +
                " " +
                LocaleKeys.command.tr() +
                ")"
            : LocaleKeys.choose_command.tr(),
        style: GlobalStyles.normalStyle.copyWith(
            fontSize: appBarSize,
            color: ColorConstants().white1MBKE,
            fontWeight: FontWeight.w600),
        textAlign: TextAlign.center,
      ),
    );
  }
}
