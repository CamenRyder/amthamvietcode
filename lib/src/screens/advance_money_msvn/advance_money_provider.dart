import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/advance_money_msvn/advance_money_screen.dart';
import 'package:msvn/src/screens/advance_money_msvn/model/advance_history_model.dart';
import 'package:msvn/src/screens/advance_money_msvn/widget/confirm_advance_dialog.dart';
import 'package:msvn/src/screens/ideposit/widget/success_icon.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/advance_money/models/advance_aUTOADV_model.dart';
import 'package:shared/modules/advance_money/models/advance_history_response.dart';
import 'package:shared/modules/advance_money/models/advance_info_response.dart';
import 'package:shared/modules/language/bloc/language/language_event.dart';

import 'package:shared/globals.dart' as globals;
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_event.dart';

class AdvancedMoneyProvider extends StatefulWidget {
  int selectTab;
  bool isIpad;
  String accountNo;
  AdvancedMoneyProvider(
      {super.key,
      required this.selectTab,
      required this.isIpad,
      this.accountNo = ""});

  @override
  State<AdvancedMoneyProvider> createState() => _AdvancedMoneyProviderState();
}

class _AdvancedMoneyProviderState extends State<AdvancedMoneyProvider>
    with TickerProviderStateMixin {
  DateTime _fromDate = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
  DateTime _toDate = DateTime.now();
  AdvanceHistoryResponse? advanceHistoryResponse;
  AdvanceInfoResponse? advanceInfoResponse;
  late AdvanceMoneyBloc advanceMoneyBloc;
  String contractNo = "";
  bool isSubmiting = false;
  bool isLoading = false;
  late TabController tabController;
  late LanguageBloc languageBloc;
  SubAccountBloc subAccountBloc = SubAccountBloc();
  List<AdvanceHistoryModel> listAdvanceHistory = [];
  List<aUTOADVModel> listaUTOADV = [];
  String messObject = "";
  String min = "";
  String max = "";
  String accountNo = "";
  bool isNoRight = false;
  bool isError = false;
  TextEditingController _textEditingController = new TextEditingController();
  num selectStatus = -3;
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
    if (widget.accountNo != null) {
      accountNo = widget.accountNo;
    } else {
      accountNo = selectAccout;
    }
    // TODO: implement initState
    super.initState();
    print("chạy init state  ");
    subAccountBloc.add(GetListSubAccount());
    advanceMoneyBloc = AdvanceMoneyController().moneyTransferBloc;
    advanceMoneyBloc
        .add(AdvanceMoneyGetInfo(accountNo:  accountNo, isBVSC: true));
    tabController =
        TabController(initialIndex: widget.selectTab, length: 2, vsync: this);

    tabController.addListener(() {
      if (tabController.index == 0) {
        advanceMoneyBloc
            .add(AdvanceMoneyGetInfo(accountNo: accountNo, isBVSC: true));
      } else {
        advanceMoneyBloc.add(AdvanceMoneyGetHistory(
            accountNo: accountNo,
            pageIndex: '1',
            status: selectStatus,
            fromDate: convertDateTimetoString(_fromDate),
            toDate: convertDateTimetoString(_toDate),
            isBVSC: false,
            min: "",
            max: ""));
      }
    });
  }

  List<AdvanceHistoryModel> converAdvanceModel(
      AdvanceHistoryResponse? advanceHistoryResponse) {
    List<AdvanceHistoryModel> listHistory = [];
    try {
      for (int i = 0; i < advanceHistoryResponse!.result!.length; i++) {
        listHistory.add(AdvanceHistoryModel(
            id: i,
            text: LocaleKeys.advance_sales.tr(),
            price: advanceHistoryResponse.result![i].grossAdvance!,
            advanceDate:
                advanceHistoryResponse.result![i].advanceDate.toString(),
            dueDate: advanceHistoryResponse.result![i].dueDate.toString(),
            tradeDate: advanceHistoryResponse.result![i].tradeDate.toString(),
            advanceFEE: advanceHistoryResponse.result![i].advanceFEE!,
            nETAdvance: advanceHistoryResponse.result![i].nETAdvance!,
            status: advanceHistoryResponse.result![i].advanceStatus!));
      }
    } catch (e) {}

    return listHistory;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AdvanceMoneyBloc, AdvanceMoneyState>(
        bloc: advanceMoneyBloc,
        listener: (BuildContext context, AdvanceMoneyState state) {
          print("AdvanceMoneyState: " + state.toString());
          if (state is AdvanceMoneyInitial) {
            setState(() {
              isLoading = false;
              isError = false;
            });
          }
          if (state is AdvanceMoneyExpiredSessionId) {}
          if (state is AdvanceMoneyError) {
            // if (state.isPop == true) {
            //   Navigator.pop(context);
            // }
            setState(() {
              isLoading = false;
              isSubmiting = false;
            });
            if (isError == false) {
              setState(() {
                isError = true;
              });
              if (state.retCode == null) {
                showErrorAlertBVSC(context, state.message!, null, () {
                  print("nhận");
                  advanceMoneyBloc.emit(AdvanceMoneyInitial());
                });
              } else {
                if (state.retCode == "288") {
                  setState(() {
                    isNoRight = true;
                  });
                }
                if (state.retCode == "37") {
                  showErrorAlertBVSC(context, state.message!, null, () {
                    // _channel.invokeMethod<void>(
                    //   "logout",
                    // );
                  });
                } else if (state.retCode == "30") {
                  showErrorAlertBVSC(context, state.message!, null, () {
                    // _channel.invokeMethod<void>(
                    //   "logout",
                    // );
                  });
                } else {
                  showErrorAlertBVSC(
                      context,
                      getCodeECS(
                        int.parse(state.retCode!),
                      ),
                      null, () {
                    advanceMoneyBloc.emit(AdvanceMoneyInitial());
                  });
                }
              }
            }

            listAdvanceHistory.clear();
          }
          if (state is AdvanceMoneyHistoryDone) {
            setState(() {
              _fromDate = convertStringtoDateTime(state.fromDate)!;
              _toDate = convertStringtoDateTime(state.toDate)!;
              if (state.min != "") {
                min = num.parse(state.min).convertNumberUS();
              } else {
                min = "";
              }
              if (state.max != "") {
                max = num.parse(state.max).convertNumberUS();
              } else {
                max = "";
              }

              max = state.max;
              advanceHistoryResponse = state.advanceHistoryResponse;
              listAdvanceHistory = converAdvanceModel(advanceHistoryResponse);
              isLoading = false;
              print("state.selectStatus: " + state.selectStatus.toString());
              selectStatus = state.selectStatus;
              _textEditingController.clear();
            });
            advanceMoneyBloc.emit(AdvanceMoneyInitial());
          }
          if (state is AdvanceMoneyInfoDone) {
            setState(() {
              // advanceInfoResponse = aaaaaaaaaa;
              advanceInfoResponse = state.advanceInfoResponse;
              listaUTOADV = state.listaUTOADV;
              isLoading = false;

              isNoRight = false;
              _textEditingController.clear();
            });
            advanceMoneyBloc.emit(AdvanceMoneyInitial());
          }
          if (state is AdvanceMoneyNewCashDone) {
            setState(() {
              try {
                contractNo =
                    state.advanceNewCasResponse!.result![0].contractNo!;
                isLoading = false;
              } catch (e) {
                contractNo = "";
                isLoading = false;
              }
            });
            showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return ConfirmAdvanceDialog(
                    messObject: state.messObjectEN,
                    advanceAamount: num.parse(state.cash.replaceAll(",", "")),
                    Pin: state.pin,
                    applicationFee: num.parse(state.fee.replaceAll(",", "")),
                    actuallyReceived:
                        (num.parse(state.cash.replaceAll(",", "")) -
                            num.parse(state.fee.replaceAll(",", ""))),
                    onConfirm: (pin, savePin) {
                      // print("mã pin: " + pin);

                      advanceMoneyBloc.add(AdvanceMoneySubmitNew(
                        accountNo: accountNo,
                        contractNo: contractNo,
                        confirmCode: pin,
                        isBVSC: false,
                        isSavePin: savePin,
                      ));
                    },
                    advaceMoneyBloc: advanceMoneyBloc,
                  );
                });

            advanceMoneyBloc.emit(AdvanceMoneyInitial());
          }
          if (state is AdvanceMoneySubmitNewDone) {
            setState(() {
              isSubmiting = false;
              _textEditingController.clear();
            });
            Navigator.pop(context);
            showSuccessAlertBVSC(
                context, LocaleKeys.successful_cash_advance.tr(), () {});
            tabController.animateTo(1);
          }
          if (state is AdvanceMoneyLoading) {
            setState(() {
              isLoading = true;
            });
          }
          ;
          if (state is AdvanceMoneySubmitNewLoading) {
            setState(() {
              isSubmiting = true;
            });
          }
        },
        child: AdvanceMoneyScreen(
          textEditingController: _textEditingController,
          selectStatus: selectStatus,
          fromDateMoney: _fromDate,
          toDateMoney: _toDate,
          advanceMoneyBloc: advanceMoneyBloc,
          advanceHistoryResponse: advanceHistoryResponse,
          advanceInfoResponse: advanceInfoResponse,
          listAdvanceHistory: listAdvanceHistory,
          contractNo: contractNo,
          isSubmiting: isSubmiting,
          tabController: tabController,
          isLoading: isLoading,
          subAccountBloc: subAccountBloc,
          onTap: () async {},
          listaUTOADV: listaUTOADV,
          isNoRight: isNoRight,
          messObject: messObject,
          max: max,
          min: min,
          savePin: "",
          isIpad: widget.isIpad,
          accountNo: accountNo,
        ));
  }

  Future<dynamic> showSuccessCard(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            child: Container(
              height: 280,
              decoration: BoxDecoration(
                color: Theme.of(context).dialogBackgroundColor,
                borderRadius: BorderRadius.circular(14),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: SuccessIcon(),
                      ),
                      Text(
                        LocaleKeys.utilities.tr(),
                        style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: Theme.of(context).primaryColorDark,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Text(
                          LocaleKeys.Successfully_registered_for_iDeposit.tr(),
                          style: GlobalStyles2.boldStyle.copyWith(
                            fontSize: titleSize,
                            color: Theme.of(context).primaryColorDark,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CustomButton(
                              color: ColorConstants().mainColor,
                              title: LocaleKeys.Deposit_iDeposit.tr(),
                              function: () {
                                Navigator.pop(context);
                              })
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
  }
}
