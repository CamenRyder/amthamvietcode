// ignore_for_file: unnecessary_cast

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/order_confirmation/model/order_confirmation_model.dart';
import 'package:msvn/src/screens/order_confirmation/order_confirmation_screen.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:shared/modules/language/bloc/language/language_event.dart';
import 'package:shared/modules/order_confirm/model/order_confirm_history_response.dart';
import 'package:shared/modules/order_confirm/model/order_confirm_response.dart';

import 'package:shared/globals.dart' as globals;
import 'package:shared/modules/order_confirm/model/order_confirmation_view_model.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_event.dart';

class OrderConfirmationProvider extends StatefulWidget {
  bool isIpad;
  OrderConfirmationProvider({super.key, required this.isIpad});

  @override
  State<OrderConfirmationProvider> createState() =>
      _OrderConfirmationProviderState();
}

class _OrderConfirmationProviderState extends State<OrderConfirmationProvider>
    with TickerProviderStateMixin {
  late OrderConfirmBloc orderConfirmBloc;
  late TabController tabController;
  List<OrderConfirmationViewModel> listOrderConfirmation = [];
  List<OrderConfirmationViewModel> listOrderConfirmationHistory = [];
  OrderConfirmResponse? orderConfirmResponse;
  TextEditingController searchController = new TextEditingController();
  TextEditingController searchHistoryController = new TextEditingController();
  OrderConfirmHistoryResponse? orderConfirmHistoryResponse;
  DateTime fromDate = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
  DateTime toDate = DateTime.now();
  DateTime historyFrDate = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
  DateTime historyTDate = DateTime.now();
  bool isLoading = false;
  String accountNo = "";
  bool submitDone = false;
  String sideHistory = "-3";
  String side = "-3";
  bool isError = false;
  late MethodChannel _channel;
  List<String> listStatusAdvance = [
    LocaleKeys.all.tr(), //""
    LocaleKeys.Buy.tr(), //"B"
    LocaleKeys.Sell.tr(), //S
    LocaleKeys.Sell_pledge.tr(), //3
    LocaleKeys.cancel_buy.tr(), //4
    LocaleKeys.cancel_sale.tr(), //5
    LocaleKeys.edit_buy.tr(), //6
    LocaleKeys.edit_sell.tr() //7
  ];
  // String getStringSide(int indexList) {
  //   switch (indexList) {
  //     case 0:
  //       return "";
  //     case 1:
  //       return "B";
  //     case 2:
  //       return "S";
  //     case 3:
  //       return "3";
  //     case 4:
  //       return "4";
  //     case 5:
  //       return "5";
  //     case 6:
  //       return "6";
  //     case 7:
  //       return "7";
  //     default:
  //       return "";
  //   }
  // }

  int getStringSide(String side) {
    print("widget.selectStatus: " + side.toString());
    switch (side) {
      case "":
        return 0;
      case "B":
        return 1;
      case "S":
        return 2;
      case "3":
        return 3;
      case "4":
        return 4;
      case "5":
        return 5;
      case "6":
        return 6;
      case "7":
        return 7;
      default:
        return 0;
    }
  }

  Color getColorSide(String side) {
    print("widget.selectStatus: " + side.toString());
    switch (side) {
      case "":
        return ColorConstants().green1MBKE;
      case "B":
        return ColorConstants().green1MBKE;
      case "S":
        return ColorConstants().red1MBKE;
      case "3":
        return ColorConstants().green1MBKE;
      case "4":
        return ColorConstants().red1MBKE;
      case "5":
        return ColorConstants().green1MBKE;
      case "6":
        return ColorConstants().yellow1MBKE;
      case "7":
        return ColorConstants().yellow1MBKE;
      default:
        return ColorConstants().green1MBKE;
    }
  }

  SubAccountBloc subAccountBloc = SubAccountBloc();
  late LanguageBloc languageBloc;
  void getAccount(String langId, String session, String accountNo,
      String customerId, String otpType, String linkURL) {
    setState(() {
      globals.accountNo = accountNo;
      globals.sessionID = session;
      globals.customerId = customerId;
      globals.langId = langId;
      globals.linkURL = linkURL;
      globals.otpType = otpType;
      globals.statusIDeposit = -2;
      globals.indexDateIDeposit = -1;
      globals.sendMoney = "";
      globals.fromDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 365);
      globals.toDate = DateTime.now();
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    accountNo = selectAccout;
    _channel = const MethodChannel('multiple-flutters');
    _channel = const MethodChannel('multiple-flutters');

    languageBloc = LanguageBlocController().languageBloc;

    // subAccountBloc = SubAccountBloc()..add(GetListSubAccount());

    subAccountBloc.add(GetListSubAccount());
    orderConfirmBloc = OrderConfirmController().orderConfirmBloc;
    tabController = TabController(initialIndex: 0, length: 2, vsync: this);
    // orderConfirmBloc.on((event, emit) => null)
    if (orderConfirmBloc.isClosed == false) {
      orderConfirmBloc.add(OrderConfirmGet(
          accountNo: accountNo,
          fromDate: convertDateTimetoString(fromDate),
          toDate: convertDateTimetoString(toDate),
          page: 1,
          symbol: "",
          side: side,
          orderStatus: "-1",
          isBVSC: false));

      tabController.addListener(() {
        if (tabController.index == 0) {
          FocusManager.instance.primaryFocus?.unfocus();
          setState(() {
            isLoading = true;
          });
          searchController.text = "";
          orderConfirmBloc.add(OrderConfirmGet(
              accountNo: accountNo,
              fromDate: convertDateTimetoString(fromDate),
              toDate: convertDateTimetoString(toDate),
              page: 1,
              symbol: "",
              side: side,
              orderStatus: "-1",
              isBVSC: false));
        } else {
          FocusManager.instance.primaryFocus?.unfocus();
          setState(() {
            isLoading = true;
          });
          orderConfirmBloc.add(OrderConfirmGetHistory(
              accountNo: accountNo,
              fromDate: convertDateTimetoString(historyFrDate),
              toDate: convertDateTimetoString(historyTDate),
              page: 1,
              side: sideHistory,
              symbol: "",
              orderStatus: "-1",
              isBVSC: false));
        }
      });
    }
  }

  List<OrderConfirmationViewModel> getListOrderConfimation(
      OrderConfirmResponse orderConfirmResponse) {
    List<OrderConfirmationViewModel> list = [];
    for (int i = 0; i < orderConfirmResponse.result!.length; i++) {
      OrderConfirmItem data = orderConfirmResponse.result![i];

      list.add(OrderConfirmationViewModel(
          id: data.coreId.toString(),
          symbol: data.secSymbol ?? "",
          date: convertStringtoDateTime(data.transDate ?? "")!,
          side: data.side!,
          colorSide: getColorSide(data.side!),
          volumn: data.volume ?? 0,
          price: (data.price ?? 0) / 1000,
          channel: data.channelText ?? "",
          market: data.market ?? "",
          transTime: data.transTime ?? "",
          select: false,
          check: false,
          scroll: true));
    }
    return list;
  }

  getListOrderConfimationHistory(
      OrderConfirmHistoryResponse orderConfirmHistoryResponse) {
    List<OrderConfirmationViewModel> list = [];
    for (int i = 0; i < orderConfirmHistoryResponse.result!.length; i++) {
      OrderConfirmHistoryItems data = orderConfirmHistoryResponse.result![i];

      list.add(OrderConfirmationViewModel(
          id: data.coreId.toString(),
          symbol: data.secSymbol ?? "",
          side: data.side!,
          colorSide: getColorSide(data.side!),
          date: convertStringtoDateTime(data.confirmDate ?? "")!,
          volumn: data.volume ?? 0,
          price: (data.price ?? 0) / 1000,
          channel: data.channel ?? "",
          market: data.market ?? "",
          transTime: data.transTime ?? "",
          select: false,
          check: false,
          scroll: true));
    }
    return list;
  }

  List<OrderConfirmationViewModel> searchList(
      String searchText, List<OrderConfirmationViewModel> list) {
    print("list: " + list.length.toString());
    String key = searchText.toString().toUpperCase();
    print("test: " + key);
    List<OrderConfirmationViewModel> showList = [];
    setState(() {
      showList = list.where((element) => element.symbol.contains(key)).toList()
          as List<OrderConfirmationViewModel>;
    });
    print("showList: " + showList.length.toString());
    return showList;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OrderConfirmBloc, OrderConfirmState>(
      bloc: orderConfirmBloc,
      listener: (BuildContext context, OrderConfirmState state) {
        print("OrderConfirmState: " + state.toString());
        if (state is OrderConfirmInitial) {
          setState(() {
            isLoading = false;
            isError = false;
          });
        }
        if (state is OrderConfirmLoading) {
          setState(() {
            isLoading = true;
          });
        }
        if (state is OrderConfirmGetDone) {
          setState(() {
            orderConfirmResponse = state.orderConfirmResponse;
            fromDate = state.fromDate;
            toDate = state.toDate;
            side = state.side;
            listOrderConfirmation = searchList(state.symbol,
                getListOrderConfimation(state.orderConfirmResponse));
          });
          orderConfirmBloc.emit(OrderConfirmInitial());
        }
        if (state is OrderConfirmGetHistoryDone) {
          setState(() {
            listOrderConfirmationHistory = searchList(
                state.symbol,
                getListOrderConfimationHistory(
                    state.orderConfirmHistoryResponse));
            orderConfirmHistoryResponse = state.orderConfirmHistoryResponse;
            historyFrDate = state.fromDate;
            historyTDate = state.toDate;
            sideHistory = state.side;
          });
          orderConfirmBloc.emit(OrderConfirmInitial());
        }
        if (state is OrderConfirmSignOrderListDone) {
          // showDialog(
          //     context: context,
          //     barrierDismissible: false,
          //     builder: (context) {
          //       return DialogPin1(
          //         accountNo: accountNo,
          //         list: state.listSelecet,
          //         contractNo: state.contractNo,
          //         otpType: state.otpType,
          //         otpTypeText: state.otpTypeText,
          //         title: "title",
          //         pinSave: state.pinSave,
          //         function: () {
          //           Navigator.pop(context);
          //           showDialog(
          //               context: context,
          //               builder: (context) {
          //                 return DialogSuccess(
          //                   list: state.listSelecet,
          //                   onTabDone: () {
          //                     print("bấm done");
          //                     Navigator.pop(context);
          //                     orderConfirmBloc.add(OrderConfirmGet(
          //                         accountNo: accountNo,
          //                         fromDate: convertDateTimetoString(fromDate),
          //                         toDate: convertDateTimetoString(toDate),
          //                         page: 1,
          //                         symbol: "",
          //                         side: side,
          //                         orderStatus: "-1",
          //                         isBVSC: false));
          //                     // Navigator.pushAndRemoveUntil(
          //                     //     context,
          //                     //     MaterialPageRoute(
          //                     //         builder: (context) =>
          //                     //             OrderConfirmationProvider(
          //                     //               isIpad: widget.isIpad,
          //                     //             )),
          //                     //     (route) => true);
          //                     // listSelecet = [];
          //                     // for (int i = 0;
          //                     //     i < widget.listOrderConfirmation.length;
          //                     //     i++) {
          //                     //   setState(() {
          //                     //     widget.listOrderConfirmation[i].check =
          //                     //         false;
          //                     //   });
          //                     // }
          //                   },
          //                 );
          //               });
          //           // listSelecet = [];
          //           // for (int i = 0;
          //           //     i < widget.listOrderConfirmation.length;
          //           //     i++) {
          //           //   setState(() {
          //           //     widget.listOrderConfirmation[i].check = false;
          //           //   });
          //           // }
          //         },
          //         // orderConfirmBloc: widget.orderConfirmBloc,
          //       );
          //     });

          // setState(() {
          //   listOrderConfirmationHistory = getListOrderConfimationHistory(
          //       state.orderConfirmHistoryResponse);
          //   orderConfirmHistoryResponse = state.orderConfirmHistoryResponse;
          //   fromDate = state.fromDate;
          //   toDate = state.toDate;
          // });
          // orderConfirmBloc.emit(OrderConfirmInitial());
        }
        if (state is OrderConfirmError) {
          if (state.isGetList) {
            listOrderConfirmation = [];
            listOrderConfirmationHistory = [];
          }

          if (isError == false) {
            if (state.retCode == null) {
              showErrorAlertBVSC(context, state.message!, null, () {
                orderConfirmBloc.emit(OrderConfirmInitial());
              });
            } else {
              showErrorAlertBVSC(
                  context,
                  getCodeECS(
                    int.parse(state.retCode!),
                  ),
                  state.retCode, () {
                orderConfirmBloc.emit(OrderConfirmInitial());
              });
            }
            setState(() {
              isError = true;
            });
          } else {
            setState(() {
              isError = false;
            });
          }
        }
        // if(state is OrderConfirmCodeDone){

        // }
      },
      child: OrderConfirmationScreen(
        isLoading: isLoading,
        accountNo: accountNo,
        channel: _channel,
        listOrderConfirmation: listOrderConfirmation,
        //  [
        //   OrderConfirmationViewModel(
        //       id: "1",
        //       symbol: "ACB",
        //       side: "B",
        //       date: DateTime.now(),
        //       volumn: 2000,
        //       price: 4,
        //       channel: "channel",
        //       market: "market",
        //       select: false,
        //       check: false,
        //       scroll: false,
        //       colorSide: Colors.red,
        //       transTime: "2024/03/03"),
        //   OrderConfirmationViewModel(
        //       id: "1",
        //       symbol: "ACB",
        //       side: "B",
        //       date: DateTime.now(),
        //       volumn: 2000,
        //       price: 4,
        //       channel: "channel",
        //       market: "market",
        //       select: false,
        //       check: false,
        //       scroll: false,
        //       colorSide: Colors.red,
        //       transTime: "2024/03/03"),
        //   OrderConfirmationViewModel(
        //       id: "1",
        //       symbol: "ACB",
        //       side: "B",
        //       date: DateTime.now(),
        //       volumn: 2000,
        //       price: 4,
        //       channel: "channel",
        //       market: "market",
        //       select: false,
        //       check: false,
        //       scroll: false,
        //       colorSide: Colors.red,
        //       transTime: "2024/03/03"),
        //   OrderConfirmationViewModel(
        //       id: "1",
        //       symbol: "ACB",
        //       side: "B",
        //       date: DateTime.now(),
        //       volumn: 2000,
        //       price: 4,
        //       channel: "channel",
        //       market: "market",
        //       select: false,
        //       check: false,
        //       scroll: false,
        //       colorSide: Colors.red,
        //       transTime: "2024/03/03"),
        //   OrderConfirmationViewModel(
        //       id: "1",
        //       symbol: "ACB",
        //       side: "B",
        //       date: DateTime.now(),
        //       volumn: 2000,
        //       price: 4,
        //       channel: "channel",
        //       market: "market",
        //       select: false,
        //       check: false,
        //       scroll: false,
        //       colorSide: Colors.red,
        //       transTime: "2024/03/03")
        // ],
        tabController: tabController,
        orderConfirmBloc: orderConfirmBloc,
        orderConfirmResponse: orderConfirmResponse,
        listOrderConfirmationHistory: listOrderConfirmationHistory,
        orderConfirmHistoryResponse: orderConfirmHistoryResponse,
        fromDate: fromDate,
        toDate: toDate,
        historyFrDate: historyFrDate,
        historyTDate: historyTDate,
        side: side,
        sideHistory: sideHistory,
        searchController: searchController,
        searchHistoryController: searchHistoryController,
        subAccountBloc: subAccountBloc,
        isIpad: widget.isIpad,
      ),
    );
  }
}
