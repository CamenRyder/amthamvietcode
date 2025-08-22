import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/is_number.dart';
import 'package:msvn/src/enums/server_app.dart';
import 'package:msvn/src/screens/advance_money_msvn/widget/confirm_advance_dialog.dart';
import 'package:msvn/src/screens/advance_money_msvn/widget/guide_advance.dart';
import 'package:msvn/src/screens/transaction_details_msvn/transaction_details_provider.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/currency_input_formatter.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/modules/advance_money/models/advance_aUTOADV_model.dart';
import 'package:shared/modules/advance_money/models/advance_info_response.dart';
import 'package:shared/globals.dart' as globals;

class AdvancedMoneyTab extends StatefulWidget {
  DateTime fromDateMoney;
  DateTime toDateMoney;
  AdvanceInfoResponse? advanceInfoResponse;
  String contractNo;
  AdvanceMoneyBloc advanceMoneyBloc;
  bool isSubmiting;
  bool isLoading;
  List<aUTOADVModel> listaUTOADV = [];
  bool isNoRight;
  ServerAppType serverAppType;
  String accountNo;
  String messObject;
  String savePin;
  TextEditingController textEditingController;
  AdvancedMoneyTab(
      {super.key,
      required this.fromDateMoney,
      required this.toDateMoney,
      required this.advanceInfoResponse,
      required this.advanceMoneyBloc,
      required this.contractNo,
      required this.isSubmiting,
      required this.isLoading,
      required this.listaUTOADV,
      required this.isNoRight,
      required this.serverAppType,
      required this.accountNo,
      required this.messObject,
      required this.savePin,
      required this.textEditingController});

  @override
  State<AdvancedMoneyTab> createState() => _AdvancedMoneyTabState();
}

class _AdvancedMoneyTabState extends State<AdvancedMoneyTab> {
  final GlobalKey<TooltipState> tooltipkey = GlobalKey<TooltipState>();
  bool isAutoAdvancde = false;

  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  List<String> _listFee = [];
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  // ScrollController scrollController = new ScrollController();

  void _onRefresh() async {
    widget.advanceMoneyBloc
        .add(AdvanceMoneyGetInfo(accountNo: widget.accountNo, isBVSC: true));
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (widget.advanceMoneyBloc.state is AdvanceMoneyInitial) {
      } else {
        timer.cancel();
        _refreshController.refreshCompleted();
      }
    });
  }

  List<String> getTradedate() {
    try {
      List<String> tradeDate = [];
      for (int i = 0; i < widget.advanceInfoResponse!.result!.length; i++) {
        tradeDate.add(widget.advanceInfoResponse!.result![i].tradeDate!);
      }
      return tradeDate;
    } catch (e) {
      return [
        convertDateTimetoString(
          DateTime.now(),
        )
      ];
    }
  }

  String countActuallyReceived(num money, num feeRate, num numberOfDay) {
    try {
      num actuallyReceived = money -
          num.parse(advanceFee(money, widget.advanceInfoResponse!.result!)
              .replaceAll(",", ""));
      return actuallyReceived.convertNumberUS();
    } catch (e) {
      return "0";
    }
  }

  bool getIsAutoAdvace(String accountNo) {
    print("duy: " + accountNo);
    for (int i = 0; i < widget.listaUTOADV.length; i++) {
      if (widget.listaUTOADV[i].accountNo == accountNo &&
          widget.listaUTOADV[i].aUTOADV == "2") {
        return true;
      }
    }
    return false;
  }

  num totalMaximumAdvance() {
    num total = 0;
    try {
      for (int i = 0; i < widget.advanceInfoResponse!.result!.length; i++) {
        total = total +
            (widget.advanceInfoResponse!.result![i].maximumAdvance ?? 0);
      }
      return total;
    } catch (e) {
      return total;
    }
  }

  String getMaximumAdvance() {
    try {
      return totalMaximumAdvance().convertNumberUS();
    } catch (e) {
      return "0";
    }
  }

  @override
  Widget build(BuildContext context) {
    isAutoAdvancde = getIsAutoAdvace(widget.accountNo);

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
          child: Form(
            key: _key,
            child: Column(
              children: [
                BlocBuilder<AdvanceMoneyBloc, AdvanceMoneyState>(
                    bloc: widget.advanceMoneyBloc,
                    builder: (context, AdvanceMoneyState state) {
                      if (state is AdvanceMoneyLoading) {
                        return SizedBox(
                          height: GetSize().getHeight(context) / 2,
                          child: Center(child: LoadIcon()),
                        );
                      } else {
                        return Column(
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/images/svg/walet.svg',
                                  color: ColorConstants().mainColor,
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                Text(
                                  LocaleKeys.advance_amount.tr(),
                                  style: GlobalStyles.normalStyle.copyWith(
                                      fontSize: 14,
                                      color: ColorConstants().white1MBKE),
                                ),
                                Spacer(),
                                Text(
                                  getMaximumAdvance(),
                                  style: GlobalStyles.normalStyle.copyWith(
                                      fontSize: 14,
                                      color: ColorConstants().white1MBKE),
                                )
                              ],
                            ),
                            if (isAutoAdvancde == false &&
                                widget.isNoRight == false) ...[
                              SizedBox(
                                height: 10,
                              ),
                              Theme(
                                data: Theme.of(context).copyWith(
                                    textSelectionTheme: TextSelectionThemeData(
                                        selectionColor: Colors.blue)),
                                child: TextFormField(
                                  onChanged: (value) {
                                    // setState(() {
                                    //   _money = value.replaceAll(",", "");
                                    // });
                                    // print(_money);
                                  },
                                  onFieldSubmitted: (value) {
                                    FocusManager.instance.primaryFocus?.unfocus;
                                    // getNewIDepositCalculations();
                                  },
                                  // maxLength: 15,
                                  inputFormatters: <TextInputFormatter>[
                                    FilteringTextInputFormatter.digitsOnly,
                                    NumericTextFormatter(
                                        // maxValue: 99999999
                                        maxValue: int.parse(
                                      widget.advanceInfoResponse != null
                                          ? widget.advanceInfoResponse!
                                                      .retCode ==
                                                  "1"
                                              ? "0"
                                              : widget.advanceInfoResponse!
                                                          .result!.length >
                                                      0
                                                  ? totalMaximumAdvance()
                                                      .toString()
                                                  : "0"
                                          : "0",
                                    ))
                                  ],
                                  controller: widget.textEditingController,
                                  textAlign: TextAlign.center,
                                  style: GlobalStyles.normalStyle.copyWith(
                                    color: Theme.of(context).primaryColorDark,
                                    fontSize: 28,
                                  ),
                                  cursorColor:
                                      Theme.of(context).primaryColorDark,
                                  keyboardType: TextInputType.number,
                                  validator: (value) =>
                                      value!.isEmpty ? "" : null,
                                  decoration: InputDecoration(
                                    enabledBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          width: 1,
                                          color: ColorConstants().mainColor),
                                    ),
                                    counterText: "",
                                    hintText: LocaleKeys.enter_the_amount.tr(),
                                    hintStyle:
                                        GlobalStyles.normalStyle.copyWith(
                                      color: ColorConstants().grey1MBKE,
                                      fontSize: 28,
                                    ),
                                  ),
                                ),
                              )
                            ],
                            SizedBox(
                              height: 20,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: ColorConstants()
                                    .white1MBKE
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                        15, 15, 15, 0),
                                    child: Row(
                                      children: [
                                        Text(
                                          LocaleKeys.advance_fee.tr(),
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  fontSize: 14,
                                                  color: ColorConstants()
                                                      .grey6MBKE),
                                        ),
                                        MediaQuery(
                                          data: MediaQuery.of(context)
                                              .copyWith(textScaleFactor: 1.0),
                                          child: Tooltip(
                                            message:
                                                LocaleKeys.fee_formula.tr(),
                                            textStyle: GlobalStyles.normalStyle
                                                .copyWith(
                                                    fontSize: 14,
                                                    color: ColorConstants()
                                                        .white1MBKE),
                                            margin: EdgeInsets.only(
                                                left: 20,
                                                right: GetSize()
                                                        .getWidth(context) /
                                                    4),
                                            decoration: BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(
                                                  blurRadius: 4,
                                                  color: Color.fromARGB(
                                                      83, 150, 149, 149),
                                                  offset: Offset(2, 2),
                                                )
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color:
                                                  ColorConstants().black6MBKE,
                                            ),
                                            key: tooltipkey,
                                            triggerMode:
                                                TooltipTriggerMode.manual,
                                            showDuration:
                                                const Duration(seconds: 1),
                                            child: InkWell(
                                              onTap: () {
                                                tooltipkey.currentState
                                                    ?.ensureTooltipVisible();
                                              },
                                              child: Icon(
                                                Icons.info_outline,
                                                size: 12,
                                                color:
                                                    ColorConstants().grey6MBKE,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Spacer(),
                                        Text(
                                          isNumberic(widget
                                                  .textEditingController.text
                                                  .replaceAll(",", ""))
                                              ? advanceFee(
                                                  num.parse(widget
                                                      .textEditingController
                                                      .text
                                                      .replaceAll(",", "")),
                                                  widget.advanceInfoResponse!
                                                      .result!,
                                                )
                                              : "0",
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  fontSize: 14,
                                                  color: ColorConstants()
                                                      .white1MBKE,
                                                  fontWeight: FontWeight.w400),
                                        )
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                        15, 15, 15, 15),
                                    child: Row(
                                      children: [
                                        Text(
                                          LocaleKeys.net_amount_received.tr(),
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  fontSize: 14,
                                                  color: ColorConstants()
                                                      .grey6MBKE),
                                        ),
                                        Spacer(),
                                        Text(
                                          isNumberic(widget.textEditingController.text
                                                  .replaceAll(",", ""))
                                              ? countActuallyReceived(
                                                  num.parse(widget
                                                      .textEditingController
                                                      .text
                                                      .replaceAll(",", "")),
                                                  widget.advanceInfoResponse!.result!.length > 0
                                                      ? widget
                                                              .advanceInfoResponse!
                                                              .result![0]
                                                              .feeRate ??
                                                          0
                                                      : 0,
                                                  widget.advanceInfoResponse!.result!.length > 0
                                                      ? widget
                                                              .advanceInfoResponse!
                                                              .result![0]
                                                              .numberOfday ??
                                                          0
                                                      : 0)
                                              : "0",
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  fontSize: 14,
                                                  color: ColorConstants()
                                                      .white1MBKE,
                                                  fontWeight: FontWeight.w600),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isAutoAdvancde == true ||
                                widget.isNoRight == true) ...[
                              SizedBox(
                                height: 25,
                              ),
                              Text(
                                LocaleKeys.you_are_automatic_cash_advance.tr(),
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.clip,
                                style: GlobalStyles.normalStyle.copyWith(
                                    fontStyle: FontStyle.italic,
                                    fontSize: 14,
                                    color: ColorConstants().mainColor),
                              ),
                              SizedBox(
                                height: 50,
                              )
                            ] else ...[
                              SizedBox(
                                height: 50,
                              ),
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              TransactionDetailsProvider(
                                            advanceMoneyBloc:
                                                widget.advanceMoneyBloc,
                                            isIpad: globals.isIpad,
                                            tradeDate: getTradedate(),
                                          ),
                                        ),
                                      );
                                      // Navigator.push(
                                      //   context,
                                      //   MaterialPageRoute(
                                      //       builder: (context) => AdvanceDetailScreen(
                                      //           // advanceMoneyBloc: widget.advanceMoneyBloc,
                                      //           )),
                                      // );
                                    },
                                    child: Text(
                                      LocaleKeys.transaction_details_sell.tr(),
                                      style: GlobalStyles.normalStyle.copyWith(
                                          decoration: TextDecoration.underline,
                                          fontSize: 14,
                                          color: ColorConstants().mainColor),
                                    ),
                                  ),
                                  Icon(
                                    Icons.info_outline,
                                    size: 12,
                                    color: ColorConstants().mainColor,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15,
                              ),
                            ],
                            Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                GuideAdvance()));
                                  },
                                  child: Text(
                                    LocaleKeys.instructions_for_advance_payment
                                        .tr(),
                                    style: GlobalStyles.normalStyle.copyWith(
                                        decoration: TextDecoration.underline,
                                        fontSize: 14,
                                        color: ColorConstants().mainColor),
                                  ),
                                ),
                                Icon(
                                  Icons.info_outline,
                                  size: 12,
                                  color: ColorConstants().mainColor,
                                ),
                              ],
                            ),
                          ],
                        );
                      }
                    }),
                Spacer(),
                isAutoAdvancde
                    ? SizedBox()
                    : Container(
                        margin: EdgeInsets.symmetric(vertical: 10),
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: (widget.textEditingController.text
                                      .replaceAll(",", "") !=
                                  "")
                              ? (double.parse(widget.textEditingController.text
                                          .replaceAll(",", "")) !=
                                      0)
                                  ? ColorConstants().mainColor
                                  : ColorConstants().mainColor.withOpacity(0.4)
                              : ColorConstants().mainColor.withOpacity(0.4),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () {
                            if (_key.currentState?.validate() ?? true) {
                              if (double.parse(widget.textEditingController.text
                                      .replaceAll(",", "")) <=
                                  0) {
                              } else {
                                _AdvanceMoneyNewCash();
                                // showDialog(
                                //     barrierDismissible: false,
                                //     context: context,
                                //     builder: (context) {
                                //       return ConfirmAdvanceDialog(
                                //         advanceAamount: widget
                                //             .textEditingController.text
                                //             .replaceAll(",", ""),
                                //         savePin: widget.savePin,
                                //         applicationFee: advanceFee(
                                //           num.parse(widget
                                //               .textEditingController.text
                                //               .replaceAll(",", "")),
                                //           widget.advanceInfoResponse!.result!,
                                //         ),
                                //         actuallyReceived: countActuallyReceived(
                                //             num.parse(widget
                                //                 .textEditingController.text
                                //                 .replaceAll(",", "")),
                                //             widget.advanceInfoResponse!.result!
                                //                         .length >
                                //                     0
                                //                 ? widget.advanceInfoResponse!
                                //                         .result![0].feeRate ??
                                //                     0
                                //                 : 0,
                                //             widget.advanceInfoResponse!.result!
                                //                         .length >
                                //                     0
                                //                 ? widget.advanceInfoResponse!
                                //                         .result![0].numberOfday ??
                                //                     0
                                //                 : 0),
                                //         onConfirm: (pin, savePin) {
                                //           // print("mã pin: " + pin);

                                //           widget.advanceMoneyBloc
                                //               .add(AdvanceMoneySubmitNew(
                                //             accountNo: widget.accountNo,
                                //             contractNo: widget.contractNo,
                                //             confirmCode: pin,
                                //             isBVSC: false,
                                //             isSavePin: savePin,
                                //           ));
                                //         },
                                //         advaceMoneyBloc: widget.advanceMoneyBloc,
                                //       );
                                //     });
                              }
                            }
                            // widget.advanceMoneyBloc.add(AdvanceMoneyNewCash(
                            //   accountNo: widget.accountNo,
                            //   tradeDateList: widget.advanceInfoResponse!
                            //           .result![0].tradeDate ??
                            //       convertDateTimetoString(DateTime.now()),
                            //   fee: advanceFee(
                            //           num.parse(_money),
                            //           widget.advanceInfoResponse!.result!
                            //                       .length >
                            //                   0
                            //               ? widget.advanceInfoResponse!
                            //                       .result![0].feeRate ??
                            //                   0
                            //               : 0,
                            //           widget.advanceInfoResponse!.result!
                            //                       .length >
                            //                   0
                            //               ? widget.advanceInfoResponse!
                            //                       .result![0].numberOfday ??
                            //                   0
                            //               : 0)
                            //       .replaceAll(",", ""),
                            //   cash: _money,
                            //   maximum: totalMaximumAdvance().toString(),
                            //   isBVSC: false,
                            // ));

                            ///
                            // if (DateTime.now().hour >= 8 &&
                            //     DateTime.now().hour <= 16) {
                            //   } else {
                            //   showErrorAlertBVSC(
                            //       context,
                            //       LocaleKeys.error_advanced_outtime.tr(),
                            //       null,
                            //       () {});
                            // }
                          },
                          child: Center(
                            child: Text(
                              LocaleKeys.Continue.tr(),
                              style: GlobalStyles.normalStyle.copyWith(
                                fontSize: appBarSize,
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String advanceFee(num money, List<AdvanceInfoItem> listAdvaceInfo) {
    num advanceFee = 0;
    num cash = money;

    try {
      _listFee = [];
      for (int i = 0; i < listAdvaceInfo.length; i++) {
        if (cash - listAdvaceInfo[i].maximumAdvance! < 0) {
          int _fee = ((listAdvaceInfo[i].feeRate ?? 0) /
                  36000 *
                  (cash) *
                  listAdvaceInfo[i].numberOfday!)
              .ceil();
          print("_fee1 ${listAdvaceInfo[i].feeRate ?? 0}" +
              " / 36000 * " +
              cash.toString() +
              " * ${listAdvaceInfo[i].numberOfday!}");
          print("_fee1 " + i.toString() + _fee.toString());
          _listFee.add(_fee.toString());
          advanceFee = advanceFee + _fee;
          return advanceFee.convertNumberUS();
        } else {
          num _fee = ((listAdvaceInfo[i].feeRate ?? 0) /
                  36000 *
                  (listAdvaceInfo[i].maximumAdvance!) *
                  listAdvaceInfo[i].numberOfday!)
              .ceil();
          print("_fee2 ${listAdvaceInfo[i].feeRate ?? 0}" +
              " / 36000 * " +
              cash.toString() +
              " * ${listAdvaceInfo[i].maximumAdvance! * (listAdvaceInfo[i].numberOfday!)}");
          print("_fee2 " + i.toString() + _fee.toString());
          _listFee.add(_fee.toString());
          advanceFee = advanceFee + _fee;
          cash = cash - listAdvaceInfo[i].maximumAdvance!;
        }
      }
      return advanceFee.convertNumberUS();
    } catch (e) {
      return "0";
    }
  }

  _AdvanceMoneyNewCash() {
    List<String> _tradeDateList = [];
    List<String> _fee = _listFee;
    List<String> _cash = [];
    List<String> _maximum = [];

    num cash =
        double.parse(widget.textEditingController.text.replaceAll(",", ""));
    print(
        "duy length: " + widget.advanceInfoResponse!.result!.length.toString());
    for (int i = 0; i < widget.advanceInfoResponse!.result!.length; i++) {
      print("duy index: " + i.toString());
      AdvanceInfoItem _advance = widget.advanceInfoResponse!.result![i];

      if (cash - _advance.maximumAdvance! < 0) {
        _tradeDateList
            .add(_advance.tradeDate ?? convertDateTimetoString(DateTime.now()));
        _maximum.add(_advance.maximumAdvance.toString());
        _cash.add((cash).toString());
        widget.advanceMoneyBloc.add(AdvanceMoneyNewCash(
          accountNo: widget.accountNo,
          tradeDateList: _tradeDateList,
          fee: _fee,
          cash: _cash,
          maximum: _maximum,
          isBVSC: false,
        ));
        return;
      } else {
        _tradeDateList
            .add(_advance.tradeDate ?? convertDateTimetoString(DateTime.now()));
        _maximum.add(_advance.maximumAdvance.toString());
        _cash.add(_advance.maximumAdvance.toString());
        cash = cash - _advance.maximumAdvance!;
      }
    }

    widget.advanceMoneyBloc.add(AdvanceMoneyNewCash(
      accountNo: widget.accountNo,
      tradeDateList: _tradeDateList,
      fee: _fee,
      cash: _cash,
      maximum: _maximum,
      isBVSC: false,
    ));
  }
}
