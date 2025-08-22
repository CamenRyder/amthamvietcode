import 'package:flutter/material.dart'; 
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/enums/server_app.dart'; 
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:msvn/src/screens/statement_msvn/model/statement_money_model.dart';
import 'package:msvn/src/screens/statement_msvn/model/statement_stock_model.dart';
import 'package:msvn/src/screens/statement_msvn/statement_screen.dart'; 

import 'package:shared/modules/statement/bloc/statement/statement_bloc_public.dart';
import 'package:shared/modules/statement/model/statement_money_response.dart';
import 'package:shared/modules/statement/model/statement_stock_response.dart';

import 'package:shared/globals.dart' as globals; 

class StatemetnProvider extends StatefulWidget {
  ServerAppType serverAppType;
  bool isIpad;
  StatemetnProvider(
      {super.key, required this.serverAppType, required this.isIpad});

  @override
  State<StatemetnProvider> createState() => _StatemetnProviderState();
}

class _StatemetnProviderState extends State<StatemetnProvider>
    with TickerProviderStateMixin {
  StatementMoneyResponse? statementMoneyResponse;
  StatementMoneyResponse? statementMoneyLoadMore;
  StatementStockResponse? statementStockResponse;
  late StatementBloc statementBloc;
  int? indexSelect = 1;
  bool isLoading = false;
  DateTime _fromDateMoney = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
  DateTime _toDateMoney = DateTime.now();
  DateTime _fromDateStock = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
  DateTime _toDateStock = DateTime.now();
  late TabController tabController;
  TextEditingController searchController = new TextEditingController(text: "");
  String accountNo = "";
  num closing = 0;
  num opening = 0;
  SubAccountBloc subAccountBloc = SubAccountBloc();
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
    print("Build 5");
    // TODO: implement initState

    accountNo = selectAccout;

    // languageBloc = LanguageBlocController().languageBloc;

    // subAccountBloc = SubAccountBloc()..add(GetListSubAccount());
    // _channel.setMethodCallHandler((call) async {
    //   if (call.method == "getAccount") {
    //     print("---------------${call.arguments.toString()}");
    //     var data = call.arguments.toString().split(",");
    //     print("printdata\n${data}");
    //     getAccount(
    //         data[0].toString().trim(),
    //         data[1].toString().trim(),
    //         data[2].toString().trim(),
    //         data[3].toString().trim(),
    //         data[4].toString().trim(),
    //         data[5].toString().trim());
    //     print("Langid is: ${globals.langId}");
    //     // context.resetLocale();
    //     // context.deleteSaveLocale();
    //     if (globals.langId.toString().trim() == "1") {
    //       print("Tien Vietssss");
    //       languageBloc.add(ChangeLanguage(language: "VI"));

    //       context.setLocale(Locale('vi'));
    //     } else {
    //       print("Tien Anhssss");
    //       languageBloc.add(ChangeLanguage(language: "EN"));
    //       // context.resetLocale();
    //       context.setLocale(Locale('en'));
    //     }
    //     subAccountBloc = SubAccountBloc()..add(GetListSubAccount());
    //     statementBloc.add(GetStatementMoney(
    //         accountNo: globals.accountNo,
    //         page: 1,
    //         fromDate: convertDateTimetoString(_fromDateMoney),
    //         toDate: convertDateTimetoString(_toDateMoney),
    //         isBVSC: false));

    //     print(data);
    //     print("loacale ${context.locale}");
    //   } else {
    //     throw Exception('not implemented ${call.method}');
    //   }
    // });

    statementBloc = StatementController().statementBloc;
    tabController = TabController(initialIndex: 0, length: 2, vsync: this);
    tabController.addListener(() {
      if (tabController.index == 0) {
        statementBloc.add(GetStatementMoney(
            accountNo: accountNo,
            page: 1,
            fromDate: convertDateTimetoString(_fromDateMoney),
            toDate: convertDateTimetoString(_toDateMoney),
            isBVSC: false));
      } else {
        statementBloc.add(
          GetStatementStock(
              // accountNo: subAccoutList[widget.indexSelect].accountNo.toString(),
              accountNo: accountNo,
              fromDate: convertDateTimetoString(_fromDateStock),
              toDate: convertDateTimetoString(_toDateStock),
              stockType: "",
              symbol: "",
              page: 1,
              isBVSC: false),
        );
      }
    });
    super.initState();
  }

  List<StatementMoneyModel> listStatementMoney = [];
  List<StatementStockModel> listStatementStock = [];

  maplistLoadmore(StatementMoneyResponse? statementMoneyRespons) {
    if (statementMoneyRespons != null) {
      if (statementMoneyRespons.rowCount! > 20) {
        for (int i = 1; i < statementMoneyRespons.result!.length - 1; i++) {
          StatementMoneyItem statementMoneyItem =
              statementMoneyRespons.result![i];
          listStatementMoney.add(
            StatementMoneyModel(
                id: 1,
                title: statementMoneyItem.remark ?? "",
                money: statementMoneyItem.up! > statementMoneyItem.down!
                    ? statementMoneyItem.up ?? 0
                    : (statementMoneyItem.down! * -1) ?? 0,
                date: statementMoneyItem.dueDate ?? ""),
          );
        }
      } else {
        for (int i = 1; i <= statementMoneyRespons.rowCount!; i++) {
          StatementMoneyItem statementMoneyItem =
              statementMoneyRespons.result![i];
          listStatementMoney.add(
            StatementMoneyModel(
                id: 1,
                title: statementMoneyItem.remark ?? "",
                money: statementMoneyItem.up! > statementMoneyItem.down!
                    ? statementMoneyItem.up ?? 0
                    : (statementMoneyItem.down! * -1),
                date: statementMoneyItem.dueDate ?? ""),
          );
        }
      }
    }
  }

  List<StatementMoneyModel> maplistStatementMoney(
      StatementMoneyResponse? statementMoneyRespons) {
    List<StatementMoneyModel> list = [];
    try {
      if (statementMoneyRespons != null) {
        if (statementMoneyRespons.retCode != "1") {
          for (int i = 1; i < statementMoneyRespons.result!.length - 1; i++) {
            StatementMoneyItem statementMoneyItem =
                statementMoneyRespons.result![i];
            list.add(
              StatementMoneyModel(
                  id: 1,
                  title: statementMoneyItem.remark ?? "",
                  money: statementMoneyItem.up! > statementMoneyItem.down!
                      ? statementMoneyItem.up ?? 0
                      : (statementMoneyItem.down! * -1) ?? 0,
                  date: statementMoneyItem.dueDate ?? ""),
            );
          }
        }
      }
    } catch (e) {}
    return list;
  }

  List<StatementStockModel> maplistStatementStock(
      StatementStockResponse? statementStockResponse) {
    List<StatementStockModel> list = [];
    try {
      if (statementStockResponse!.result!.length > 0) {
        if (statementStockResponse.retCode != "1") {
          // if (statementStockResponse.rowCount! > 20) {
          //   for (int i = 1; i < statementStockResponse.result!.length - 1; i++) {
          //     StatementStockItem statementStockItem =
          //         statementStockResponse.result![0].detail![i];
          //     list.add(
          //       StatementStockModel(
          //           id: i,
          //           symbol: statementStockItem.symbol ?? "-",
          //           remark: statementStockItem.remark ?? "",
          //           profit: statementStockItem.up! > statementStockItem.down!
          //               ? statementStockItem.up ?? 0
          //               : (statementStockItem.down! * -1) ?? 0,
          //           date: statementStockItem.transDate ?? ""),
          //     );
          //   }
          // } else {
          for (int j = 0; j < statementStockResponse.result!.length; j++) {
            for (int i = 0;
                i < statementStockResponse.result![j].detail!.length;
                i++) {
              if (statementStockResponse.result![j].detail![i].stockType ==
                  "Opening") {
                opening = statementStockResponse.result![j].detail![i].balance!;
              } else if (statementStockResponse
                      .result![j].detail![i].stockType ==
                  "Closing") {
                closing = statementStockResponse.result![j].detail![i].balance!;
              } else {
                StatementStockItem statementStockItem =
                    statementStockResponse.result![j].detail![i];
                list.add(
                  StatementStockModel(
                      id: i,
                      symbol: statementStockItem.symbol ?? "-",
                      remark: statementStockItem.remark ?? "",
                      profit: statementStockItem.up! > statementStockItem.down!
                          ? statementStockItem.up ?? 0
                          : (statementStockItem.down! * -1) ?? 0,
                      openingQtty: statementStockItem.openingQtty!,
                      endQtt: statementStockItem.closingQtty!,
                      date: convertStringtoDateTime(
                          statementStockItem.transDate!)!),
                );
              }
            }
          }
        }
      }
    } catch (e) {}
    // }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<StatementBloc, StatementState>(
      bloc: statementBloc,
      listener: (BuildContext context, StatementState state) {
        if (state is StatementInitial) {
          setState(() {
            isLoading = false;
          });
        }
        if (state is StatementError) {
          if (state.retCode == null) {
            if (state.retCode == "37") {
              statementBloc.emit(StatementInitial());
            } else {
              showErrorAlertBVSC(
                  context, "SubAccountBloc: " + state.message!, null, () {
                listStatementMoney.clear();
                listStatementStock.clear();
                statementBloc.emit(StatementInitial());
              });
            }
          } else {
            showErrorAlertBVSC(
                context,
                getCodeECS(
                  int.parse(state.retCode!),
                ),
                state.retCode, () {
              listStatementMoney.clear();
              listStatementStock.clear();
              statementBloc.emit(StatementInitial());
            });
          }
        }
        if (state is StatementLoading) {
          setState(() {
            isLoading = true;
          });
        }
        if (state is StatementMoneyGetDone) {
          setState(() {
            statementMoneyResponse = state.statementMoneyResponse;
            listStatementMoney =
                maplistStatementMoney(state.statementMoneyResponse);
            // maplistLoadmore(statementMoneyResponse);
          });
          _fromDateMoney = state.fromDate;
          _toDateMoney = state.toDate;
          statementBloc.emit(StatementInitial());
        }
        if (state is StatementGetHollow) {
          // setState(() {
          //   maplistLoadmore(statementMoneyResponse);
          // });
          statementBloc.emit(StatementInitial());
        }
        if (state is StatementLoadMoreDone) {
          // setState(() {
          //   statementMoneyResponse = state.statementMoneyResponse;
          // });

          maplistLoadmore(state.statementMoneyResponse);

          statementBloc.emit(StatementInitial());
        }
        if (state is StatementStockGetDone) {
          setState(() {
            statementStockResponse = state.statementStockResponse;
            listStatementStock =
                maplistStatementStock(state.statementStockResponse);
            searchController.text = state.symbol;
            _fromDateStock = state.fromDate;
            _toDateStock = state.toDate;
            // maplistLoadmore(statementMoneyResponse);
          });

          statementBloc.emit(StatementInitial());
        }
      },
      child: StatementScreen(
          subAccountBloc: subAccountBloc,
          accountNo: accountNo,
          onChangeAccount: (p0) {
            setState(() {
              indexSelect = p0;
            });
          },
          // channel: _channel,
          searchController: searchController,
          fromDateMoney: _fromDateMoney,
          toDateMoney: _toDateMoney,
          fromDateStock: _fromDateStock,
          toDateStock: _toDateStock,
          indexSelect: indexSelect!,
          listStatementMoney: listStatementMoney,
          statementMoneyRespons: statementMoneyResponse,
          listStatementStock: listStatementStock,
          statementMoneyLoadMore: statementMoneyLoadMore,
          isLoading: isLoading,
          statementBloc: statementBloc,
          serverAppType: widget.serverAppType,
          tabController: tabController,
          opening: opening,
          closing: closing,
          isIpad: widget.isIpad),
    );
  }
}




////Sửa thanh search

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:msvn/main.dart';
// import 'package:msvn/src/config/code_error/res_code.dart';
// import 'package:msvn/src/enums/server_app.dart';
// import 'package:msvn/src/widgets/constants.dart';
// import 'package:msvn/src/widgets/dialog_time.dart';
// import 'package:msvn/src/screens/statement/model/statement_money_model.dart';
// import 'package:msvn/src/screens/statement/model/statement_stock_model.dart';
// import 'package:msvn/src/screens/statement/statement_screen.dart';
// import 'package:shared/modules/language/bloc/language/language_event.dart';
// import 'package:shared/modules/statement/bloc/statement/statement_bloc_public.dart';
// import 'package:shared/modules/statement/model/statement_money_response.dart';
// import 'package:shared/modules/statement/model/statement_stock_response.dart';

// import 'package:shared/globals.dart' as globals;
// import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';

// class StatemetnProvider extends StatefulWidget {
//   ServerAppType serverAppType;
//   bool isIpad;
//   StatemetnProvider(
//       {super.key, required this.serverAppType, required this.isIpad});

//   @override
//   State<StatemetnProvider> createState() => _StatemetnProviderState();
// }

// class _StatemetnProviderState extends State<StatemetnProvider>
//     with TickerProviderStateMixin {
//   StatementMoneyResponse? statementMoneyResponse;
//   StatementMoneyResponse? statementMoneyLoadMore;
//   StatementStockResponse? statementStockResponse;
//   late StatementBloc statementBloc;
//   int? indexSelect = 1;
//   bool isLoading = false;
//   DateTime _fromDateMoney = DateTime(
//       DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
//   DateTime _toDateMoney = DateTime.now();
//   DateTime _fromDateStock = DateTime(
//       DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
//   DateTime _toDateStock = DateTime.now();
//   late TabController tabController;
//   late LanguageBloc languageBloc;
//   late MethodChannel _channel;
//   TextEditingController searchController = new TextEditingController(text: "");

//   num closing = 0;
//   num opening = 0;
//   SubAccountBloc subAccountBloc = SubAccountBloc();
//   void getAccount(String langId, String session, String accountNo,
//       String customerId, String otpType, String linkURL) {
//     setState(() {
//       globals.accountNo = accountNo;
//       globals.sessionID = session;
//       globals.customerId = customerId;
//       globals.langId = langId;
//       globals.linkURL = linkURL;
//       globals.otpType = otpType;
//       globals.statusIDeposit = -2;
//       globals.indexDateIDeposit = -1;
//       globals.sendMoney = "";
//       globals.fromDate = DateTime(
//           DateTime.now().year, DateTime.now().month, DateTime.now().day - 365);
//       globals.toDate = DateTime.now();
//     });
//   }

//   @override
//   void initState() {
//     print("Build 5");
//     // TODO: implement initState

//     _channel = const MethodChannel('multiple-flutters');
//     _channel = const MethodChannel('multiple-flutters');

//     languageBloc = LanguageBlocController().languageBloc;

//     // subAccountBloc = SubAccountBloc()..add(GetListSubAccount());
//     _channel.setMethodCallHandler((call) async {
//       if (call.method == "getAccount") {
//         print("---------------${call.arguments.toString()}");
//         var data = call.arguments.toString().split(",");
//         print("printdata\n${data}");
//         getAccount(
//             data[0].toString().trim(),
//             data[1].toString().trim(),
//             data[2].toString().trim(),
//             data[3].toString().trim(),
//             data[4].toString().trim(),
//             data[5].toString().trim());
//         print("Langid is: ${globals.langId}");
//         // context.resetLocale();
//         // context.deleteSaveLocale();
//         if (globals.langId.toString().trim() == "1") {
//           print("Tien Vietssss");
//           languageBloc.add(ChangeLanguage(language: "VI"));

//           context.setLocale(Locale('vi'));
//         } else {
//           print("Tien Anhssss");
//           languageBloc.add(ChangeLanguage(language: "EN"));
//           // context.resetLocale();
//           context.setLocale(Locale('en'));
//         }
//         subAccountBloc = SubAccountBloc()..add(GetListSubAccount());
//         statementBloc.add(GetStatementMoney(
//             accountNo: globals.accountNo,
//             page: 1,
//             fromDate: convertDateTimetoString(_fromDateMoney),
//             toDate: convertDateTimetoString(_toDateMoney),
//             isBVSC: false));

//         print(data);
//         print("loacale ${context.locale}");
//       } else {
//         throw Exception('not implemented ${call.method}');
//       }
//     });

//     statementBloc = StatementController().statementBloc;
//     tabController = TabController(initialIndex: 0, length: 2, vsync: this);
//     tabController.addListener(() {
//       if (tabController.index == 0) {
//         statementBloc.add(GetStatementMoney(
//             accountNo: globals.accountNo,
//             page: 1,
//             fromDate: convertDateTimetoString(_fromDateMoney),
//             toDate: convertDateTimetoString(_toDateMoney),
//             isBVSC: false));
//       } else {
//         statementBloc.add(
//           GetStatementStock(
//               // accountNo: subAccoutList[widget.indexSelect].accountNo.toString(),
//               accountNo: globals.accountNo,
//               fromDate: convertDateTimetoString(_fromDateStock),
//               toDate: convertDateTimetoString(_toDateStock),
//               stockType: "",
//               symbol: "",
//               page: 1,
//               isBVSC:
//                   widget.serverAppType == ServerAppType.BVSC ? true : false),
//         );
//       }
//     });
//     super.initState();
//   }

//   List<StatementMoneyModel> listStatementMoney = [];
//   List<StatementStockFullModel> listStatementStockFullModel = [];

//   maplistLoadmore(StatementMoneyResponse? statementMoneyRespons) {
//     if (statementMoneyRespons != null) {
//       if (statementMoneyRespons.rowCount! > 20) {
//         for (int i = 1; i < statementMoneyRespons.result!.length - 1; i++) {
//           StatementMoneyItem statementMoneyItem =
//               statementMoneyRespons.result![i];
//           listStatementMoney.add(
//             StatementMoneyModel(
//                 id: 1,
//                 title: statementMoneyItem.remark ?? "",
//                 money: statementMoneyItem.up! > statementMoneyItem.down!
//                     ? statementMoneyItem.up ?? 0
//                     : (statementMoneyItem.down! * -1) ?? 0,
//                 date: statementMoneyItem.dueDate ?? ""),
//           );
//         }
//       } else {
//         for (int i = 1; i <= statementMoneyRespons.rowCount!; i++) {
//           StatementMoneyItem statementMoneyItem =
//               statementMoneyRespons.result![i];
//           listStatementMoney.add(
//             StatementMoneyModel(
//                 id: 1,
//                 title: statementMoneyItem.remark ?? "",
//                 money: statementMoneyItem.up! > statementMoneyItem.down!
//                     ? statementMoneyItem.up ?? 0
//                     : (statementMoneyItem.down! * -1),
//                 date: statementMoneyItem.dueDate ?? ""),
//           );
//         }
//       }
//     }
//   }

//   List<StatementStockFullModel> searchList(
//       String searchText, List<StatementStockFullModel> list) {
//     print("list: " + list.length.toString());
//     String key = searchText.toString().toUpperCase();

//     List<StatementStockFullModel> showList = [];
//     setState(() {
//       showList = list.where((element) => element.symbol.contains(key)).toList()
//           as List<StatementStockFullModel>;
//     });
//     print("showList: " + showList.length.toString());
//     return showList;
//   }

//   List<StatementMoneyModel> maplistStatementMoney(
//       StatementMoneyResponse? statementMoneyRespons) {
//     List<StatementMoneyModel> list = [];
//     if (statementMoneyRespons != null) {
//       for (int i = 1; i < statementMoneyRespons.result!.length - 1; i++) {
//         StatementMoneyItem statementMoneyItem =
//             statementMoneyRespons.result![i];
//         list.add(
//           StatementMoneyModel(
//               id: 1,
//               title: statementMoneyItem.remark ?? "",
//               money: statementMoneyItem.up! > statementMoneyItem.down!
//                   ? statementMoneyItem.up ?? 0
//                   : (statementMoneyItem.down! * -1) ?? 0,
//               date: statementMoneyItem.dueDate ?? ""),
//         );
//       }
//     }
//     return list;
//   }

//   List<StatementStockModel> maplistStatementStock(
//       StatementStockResponse? statementStockResponse) {
//     List<StatementStockModel> list = [];
//     if (statementStockResponse!.result!.length != 0) {
//       if (statementStockResponse.result![0] != null) {
//         // if (statementStockResponse.rowCount! > 20) {
//         //   for (int i = 1; i < statementStockResponse.result!.length - 1; i++) {
//         //     StatementStockItem statementStockItem =
//         //         statementStockResponse.result![0].detail![i];
//         //     list.add(
//         //       StatementStockModel(
//         //           id: i,
//         //           symbol: statementStockItem.symbol ?? "-",
//         //           remark: statementStockItem.remark ?? "",
//         //           profit: statementStockItem.up! > statementStockItem.down!
//         //               ? statementStockItem.up ?? 0
//         //               : (statementStockItem.down! * -1) ?? 0,
//         //           date: statementStockItem.transDate ?? ""),
//         //     );
//         //   }
//         // } else {
//         for (int j = 0; j < statementStockResponse.result!.length; j++) {
//           for (int i = 0;
//               i < statementStockResponse.result![j].detail!.length;
//               i++) {
//             if (statementStockResponse.result![j].detail![i].stockType ==
//                 "Opening") {
//               opening = statementStockResponse.result![j].detail![i].balance!;
//             } else if (statementStockResponse.result![j].detail![i].stockType ==
//                 "Closing") {
//               closing = statementStockResponse.result![j].detail![i].balance!;
//             } else {
//               StatementStockItem statementStockItem =
//                   statementStockResponse.result![j].detail![i];
//               list.add(
//                 StatementStockModel(
//                     id: i,
//                     symbol: statementStockItem.symbol ?? "-",
//                     remark: statementStockItem.remark ?? "",
//                     profit: statementStockItem.up! > statementStockItem.down!
//                         ? statementStockItem.up ?? 0
//                         : (statementStockItem.down! * -1) ?? 0,
//                     openingQtty: statementStockItem.openingQtty!,
//                     endQtt: statementStockItem.closingQtty!,
//                     date: convertStringtoDateTime(
//                         statementStockItem.transDate!)!),
//               );
//             }
//           }
//         }
//       }
//     }
//     // }

//     return list;
//   }

//   List<StatementStockFullModel> maplistStatementStockTest(
//       StatementStockResponse statementStockResponse) {
//     List<StatementStockFullModel> list = [];
//     if (statementStockResponse.result!.length != 0) {
//       if (statementStockResponse.result![0] != null) {
//         // if (statementStockResponse.rowCount! > 20) {
//         //   for (int i = 1; i < statementStockResponse.result!.length - 1; i++) {
//         //     StatementStockItem statementStockItem =
//         //         statementStockResponse.result![0].detail![i];
//         //     list.add(
//         //       StatementStockModel(
//         //           id: i,
//         //           symbol: statementStockItem.symbol ?? "-",
//         //           remark: statementStockItem.remark ?? "",
//         //           profit: statementStockItem.up! > statementStockItem.down!
//         //               ? statementStockItem.up ?? 0
//         //               : (statementStockItem.down! * -1) ?? 0,
//         //           date: statementStockItem.transDate ?? ""),
//         //     );
//         //   }
//         // } else {
//         for (int j = 0; j < statementStockResponse.result!.length; j++) {
//           num open = 0;
//           num close = 0;
//           String stockName = "";
//           List<StatementStockModel> _listStatementStockModel = [];
//           for (int i = 0;
//               i < statementStockResponse.result![j].detail!.length;
//               i++) {
//             if (statementStockResponse.result![j].detail![i].stockType ==
//                 "Opening") {
//               open = statementStockResponse.result![j].detail![i].balance ?? 0;
//             } else if (statementStockResponse.result![j].detail![i].stockType ==
//                 "Closing") {
//               close = statementStockResponse.result![j].detail![i].balance!;
//             } else {
//               stockName = statementStockResponse.result![j].stockName!;
//               StatementStockItem statementStockItem =
//                   statementStockResponse.result![j].detail![i];
//               _listStatementStockModel.add(
//                 StatementStockModel(
//                     id: i,
//                     symbol: statementStockItem.symbol ?? "-",
//                     remark: statementStockItem.remark ?? "",
//                     profit: statementStockItem.up! > statementStockItem.down!
//                         ? statementStockItem.up ?? 0
//                         : (statementStockItem.down! * -1),
//                     openingQtty: statementStockItem.openingQtty!,
//                     endQtt: statementStockItem.closingQtty!,
//                     date: convertStringtoDateTime(
//                         statementStockItem.transDate!)!),
//               );
//             }
//           }
//           list.add(StatementStockFullModel(
//               opening: open,
//               close: close,
//               symbol: stockName,
//               listStatementStock: _listStatementStockModel));
//         }
//       }
//     }
//     // }

//     return list;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<StatementBloc, StatementState>(
//       bloc: statementBloc,
//       listener: (BuildContext context, StatementState state) {
//         if (state is StatementInitial) {
//           setState(() {
//             isLoading = false;
//           });
//         }
//         if (state is StatementError) {
//           if (state.retCode == null) {
//             if (state.retCode == "37") {
//               statementBloc.emit(StatementInitial());
//             } else {
//               showErrorAlertBVSC(
//                   context, "SubAccountBloc: " + state.message!, null, () {
//                 listStatementMoney.clear();
//                 listStatementStockFullModel.clear();
//                 statementBloc.emit(StatementInitial());
//               });
//             }
//           } else {
//             showErrorAlertBVSC(
//                 context,
//                 getCodeECS(
//                   int.parse(state.retCode!),
//                 ),
//                 null, () {
//               listStatementMoney.clear();
//               listStatementStockFullModel.clear();
//               statementBloc.emit(StatementInitial());
//             });
//           }
//         }
//         if (state is StatementLoading) {
//           setState(() {
//             isLoading = true;
//           });
//         }
//         if (state is StatementMoneyGetDone) {
//           setState(() {
//             statementMoneyResponse = state.statementMoneyResponse;
//             listStatementMoney =
//                 maplistStatementMoney(state.statementMoneyResponse);
//             // maplistLoadmore(statementMoneyResponse);
//           });
//           _fromDateMoney = state.fromDate;
//           _toDateMoney = state.toDate;
//           statementBloc.emit(StatementInitial());
//         }
//         if (state is StatementGetHollow) {
//           // setState(() {
//           //   maplistLoadmore(statementMoneyResponse);
//           // });
//           statementBloc.emit(StatementInitial());
//         }
//         if (state is StatementLoadMoreDone) {
//           // setState(() {
//           //   statementMoneyResponse = state.statementMoneyResponse;
//           // });

//           maplistLoadmore(state.statementMoneyResponse);

//           statementBloc.emit(StatementInitial());
//         }
//         if (state is StatementStockGetDone) {
//           setState(() {
//             statementStockResponse = state.statementStockResponse;
//             listStatementStockFullModel = searchList(state.symbol,
//                 maplistStatementStockTest(state.statementStockResponse));
//             // searchController.text = state.symbol;
//             _fromDateStock = state.fromDate;
//             _toDateStock = state.toDate;
//             // maplistLoadmore(statementMoneyResponse);
//           });

//           statementBloc.emit(StatementInitial());
//         }
//       },
//       child: StatementScreen(
//           subAccountBloc: subAccountBloc,
//           onChangeAccount: (p0) {
//             setState(() {
//               indexSelect = p0;
//             });
//           },
//           channel: _channel,
//           searchController: searchController,
//           fromDateMoney: _fromDateMoney,
//           toDateMoney: _toDateMoney,
//           fromDateStock: _fromDateStock,
//           toDateStock: _toDateStock,
//           indexSelect: indexSelect!,
//           listStatementMoney: listStatementMoney,
//           statementMoneyRespons: statementMoneyResponse,
//           // listStatementStock: listStatementStockFullModel,
//           statementMoneyLoadMore: statementMoneyLoadMore,
//           isLoading: isLoading,
//           statementBloc: statementBloc,
//           serverAppType: widget.serverAppType,
//           tabController: tabController,
//           opening: opening,
//           closing: closing,
//           isIpad: widget.isIpad),
//     );
//   }
// }
