import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/ideposit/model/caculation.dart';
import 'package:msvn/src/screens/ideposit/widget/commit_send.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/screens/ideposit/widget/guide_ideposit.dart';
import 'package:msvn/src/screens/ideposit/widget/rule_ideposit.dart';
import 'package:msvn/src/screens/ideposit/widget/success_card.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/src/widgets/currency_input_formatter.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/deposit_type/model/deposit_type_model.dart';

class SendMoney extends StatefulWidget {
  @override
  State<SendMoney> createState() => _SendMoneyState();
  TabController tapController;
  DepositTypeBloc depositTypeBloc;
  IDepositBloc idepositBloc;

  SendMoney({
    required this.depositTypeBloc,
    required this.tapController,
    required this.idepositBloc,
  });
}

class _SendMoneyState extends State<SendMoney> {
  TextEditingController searchController = TextEditingController();
  TextEditingController sendController = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  late IDepositBloc iDepositBloc;
  late IDepositBloc iDepositSubmitBloc;
  bool addToBuyingPower = false;
  bool autoRenew = false;
  bool selectVar = false;
  bool isLoad = false;
  bool buttonLoad = false;
  bool isRegisted = false;
  int balance = 0;
  String otp = "";
  DepositTypeModel term = DepositTypeModel();
  Calculations _calculations = Calculations();

  List<DepositTypeModel> data = [];
  List<DepositTypeModel> termList = [];
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  /// Creates the [KeyboardActionsConfig] to hook up the fields
  /// and their focus nodes to our [FormKeyboardActions].

  void _onRefresh() {
    widget.depositTypeBloc = DepositTypeBloc()..add(LoadDepositType());
    Timer(Duration(milliseconds: 500), () {
      _refreshController.refreshCompleted();
    });
  }

  void searchTerm() {
    List<DepositTypeModel> list = selectVar
        ? data.where((element) => element.depositType == "F").toList()
        : data.where((element) => element.depositType == "T").toList();
    setState(() {
      termList = [];

      for (var element in list) {
        if (element.depositName!.contains(searchController.text)) {
          termList.add(element);
        }
      }
    });
  }

  void getNewIDepositCalculations() {
    if (term.depositCode != "") {
      int amount = sendController.text != ""
          ? int.parse(sendController.text.toString().replaceAll(",", ""))
          : 0;
      print("Amount: $amount");

      setState(() {
        buttonLoad = true;
      });
      String depositCode = term.depositCode!;
      iDepositBloc = IDepositBloc()
        ..add(GetNewIDepositCalculations(
            amount: amount, depositCode: depositCode));
      Timer.periodic(Duration(milliseconds: 500), (timer) {
        if (iDepositBloc.state is IDepositInitial) {
        } else {
          timer.cancel();
          setState(() {
            buttonLoad = false;
          });
          if (iDepositBloc.state is IDepositCalculations) {
            var state = iDepositBloc.state as IDepositCalculations;

            setState(() {
              _calculations.totalNetValue = state.totalNetValue;
              _calculations.toDate = state.toDate;
            });
          }
        }
      });
    }
  }

  void submitIDeposit() {
    int amount = sendController.text != ""
        ? int.parse(sendController.text.toString().replaceAll(",", ""))
        : 0;
    String depositCode = term.depositCode!;
    iDepositSubmitBloc = IDepositBloc()
      ..add(GetOTP(
          amount: amount,
          autoRenew: autoRenew,
          depositCode: depositCode,
          excludeTrading: term.depositType == "F" ? false : addToBuyingPower));
  }

  @override
  void initState() {
    super.initState();
    widget.depositTypeBloc = DepositTypeBloc()..add(LoadDepositType());
    iDepositBloc = IDepositBloc()
      ..add(GetNewIDepositCalculations(amount: 0, depositCode: ""));
    setState(() {
      term = depositTypeModel;
      selectVar = selectVarIdeposit;
      sendController.text = sendMoney;
      searchController.text = "";
      addToBuyingPower = addToBuy;
      autoRenew = autoRenewIDeposit;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
          int volume =
              int.parse(sendController.text.toString().replaceAll(",", ""));

          if (volume > balance) {
            showDialog(
                context: context,
                builder: (context) => ErrorAlert(
                      title: LocaleKeys.Max_balance.tr(),
                    )).then((value) {
              searchController.text = "";
              sendMoney = "";
            });
          }
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 18,
          ),
          child: Form(
            key: _key,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SvgPicture.asset(
                          'assets/images/svg/walet.svg',
                          width: 15,
                          height: 15,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Text(
                            LocaleKeys.Maximum_deposit_value.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                              fontSize: textSize,
                              color: Theme.of(context).primaryColorDark,
                            ),
                            softWrap: true,
                            maxLines: 2,
                            textAlign: TextAlign.left,
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        BlocBuilder<DepositTypeBloc, DepositTypeState>(
                          bloc: widget.depositTypeBloc,
                          builder: (context, state) {
                            if (state is DepositTypeInitial) {
                              Future.microtask(() {
                                setState(() {
                                  sendController.text = sendMoney;
                                  searchController.text = "";
                                  term = depositTypeModel;
                                  autoRenew = autoRenewIDeposit;
                                  addToBuyingPower = addToBuy;
                                  selectVar = selectVarIdeposit;
                                  int amount = sendController.text != ""
                                      ? int.parse(sendController.text
                                          .toString()
                                          .replaceAll(",", ""))
                                      : 0;

                                  String depositCode = term.depositCode!;
                                  iDepositBloc = IDepositBloc()
                                    ..add(GetNewIDepositCalculations(
                                        amount: amount,
                                        depositCode: depositCode));
                                });
                              });

                              return Container();
                            }
                            if (state is DepositTypeLoad) {
                              if (state.retCode == "9") {
                                MethodChannel _channel;
                                _channel =
                                    const MethodChannel('multiple-flutters');
                                _channel.invokeMethod<void>("turnBack");
                              }
                              return GestureDetector(
                                onTap: () {
                                  sendController.text = processNumber(
                                      state.idepositBalance.toString());
                                },
                                child: Text(
                                  processNumber(
                                      state.idepositBalance.toString()),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    fontSize: textSize,
                                    color: Theme.of(context).primaryColorDark,
                                  ),
                                ),
                              );
                            } else {
                              return Container();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  BlocBuilder<DepositTypeBloc, DepositTypeState>(
                    bloc: widget.depositTypeBloc,
                    builder: (context, state) {
                      if (state is DepositTypeLoad) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                              textSelectionTheme: TextSelectionThemeData(
                                  selectionColor: Colors.blue)),
                          child: TextFormField(
                            onChanged: (value) {
                              getNewIDepositCalculations();
                              setState(() {
                                sendMoney = value;
                              });
                            },
                            onFieldSubmitted: (value) {
                              FocusManager.instance.primaryFocus?.unfocus;
                              int volume = int.parse(sendController.text
                                  .toString()
                                  .replaceAll(",", ""));

                              if (volume > balance) {
                                showDialog(
                                    context: context,
                                    builder: (context) => ErrorAlert(
                                          title: LocaleKeys.Max_balance.tr(),
                                        )).then((value) {
                                  searchController.text = "";
                                  sendMoney = "";
                                });
                              }
                            },
                            // maxLength: 15,
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.digitsOnly,
                              NumericTextFormatter(
                                  maxValue: state.idepositBalance == 0
                                      ? 99999
                                      : state.idepositBalance)
                            ],
                            controller: sendController,
                            textAlign: TextAlign.center,
                            style: GlobalStyles2.boldStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: appBarSize + 10,
                            ),
                            cursorColor: Theme.of(context).primaryColorDark,
                            keyboardType: TextInputType.number,
                            validator: (value) => value!.isEmpty ? "" : null,
                            decoration: InputDecoration(
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    width: 1,
                                    color: ColorConstants().blue1MBKE),
                              ),
                              counterText: "",
                              hintText: LocaleKeys.EnterDeposit.tr(),
                              hintStyle: GlobalStyles2.boldStyle.copyWith(
                                color: ColorConstants().grey1MBKE,
                                fontSize: appBarSize + 10,
                              ),
                            ),
                          ),
                        );
                      } else {
                        return Theme(
                          data: Theme.of(context).copyWith(
                              textSelectionTheme: TextSelectionThemeData(
                                  selectionColor: Colors.blue)),
                          child: TextFormField(
                            onChanged: (value) {
                              getNewIDepositCalculations();
                              setState(() {
                                sendMoney = value;
                              });
                            },
                            onFieldSubmitted: (value) {
                              FocusManager.instance.primaryFocus?.unfocus;
                              getNewIDepositCalculations();
                            },
                            // maxLength: 15,
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.digitsOnly,
                              NumericTextFormatter(maxValue: 0)
                              // Keyboard
                            ],
                            controller: sendController,
                            textAlign: TextAlign.center,
                            style: GlobalStyles2.boldStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: 28,
                            ),
                            cursorColor: Theme.of(context).primaryColorDark,
                            keyboardType: TextInputType.number,
                            validator: (value) => value!.isEmpty ? "" : null,
                            decoration: InputDecoration(
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    width: 1,
                                    color: ColorConstants().blue1MBKE),
                              ),
                              counterText: "",
                              hintText: LocaleKeys.EnterDeposit.tr(),
                              hintStyle: GlobalStyles2.boldStyle.copyWith(
                                color: ColorConstants().grey1MBKE,
                                fontSize: 28,
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SvgPicture.asset(
                          'assets/images/svg/pig.svg',
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                          ),
                          child: Text(
                            LocaleKeys.ProductSelection.tr(),
                            style: GlobalStyles2.boldStyle.copyWith(
                              color: ColorConstants().blue1MBKE,
                              fontSize: titleSize,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  //chon loai iDeposit
                  showSelectVar(),
                  //chon ki han
                  BlocBuilder<DepositTypeBloc, DepositTypeState>(
                      bloc: widget.depositTypeBloc,
                      builder: (context, state) {
                        if (state is DepositTypeInitial) {
                          Future.microtask(() {
                            setState(() {
                              isLoad = true;
                              searchController.text = "";
                            });
                          });
                          return LoadIcon();
                        }
                        if (state is DepositTypeLoad) {
                          Future.microtask(() {
                            setState(() {
                              isLoad = false;
                              balance = state.idepositBalance;
                              data = state.depositType;
                            });
                          });
                          return GestureDetector(
                            onTap: () {
                              FocusManager.instance.primaryFocus?.unfocus();
                              showTermList(context, state.depositType).then(
                                  (value) => getNewIDepositCalculations());
                            },
                            child: Container(
                              padding: EdgeInsets.only(
                                top: 20,
                                bottom: 10,
                              ),
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    width: 1,
                                    color: ColorConstants().blue1MBKE,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      term.depositName != ""
                                          ? "${term.depositTerm} ${LocaleKeys.days.tr()} (${term.interestRate}%/${LocaleKeys.year.tr()} - ${LocaleKeys.minimum_value.tr()} ${processNumber(term.minAmount.toString())}) "
                                          : LocaleKeys.Option_Term.tr(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                        fontSize: titleSize,
                                        color:
                                            Theme.of(context).primaryColorDark,
                                      ),
                                      softWrap: true,
                                      textAlign: TextAlign.left,
                                      maxLines: 2,
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Icon(
                                      Icons.arrow_right,
                                      size: 25,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        } else {
                          return Container();
                        }
                      }),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Theme.of(context).shadowColor,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 7, horizontal: 12),
                        child: BlocBuilder<IDepositBloc, IDepositState>(
                          bloc: iDepositBloc,
                          builder: (context, state) {
                            if (state is IDepositCalculations) {
                              return Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    BuildRow(
                                        title: LocaleKeys.PersumeProfit.tr(),
                                        text: processNumber(
                                            state.interestValue.toString())),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 15),
                                      child: BuildRow(
                                          title: LocaleKeys.ExpectedTax.tr(),
                                          text: processNumber(
                                              state.totalVat.toString())),
                                    ),
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 15),
                                      child: BuildRow(
                                          title: LocaleKeys
                                                  .Principal_and_profit_after_tax
                                              .tr(),
                                          text: processNumber(
                                              state.totalNetValue.toString())),
                                    ),
                                    BuildRow(
                                        title: LocaleKeys.Profit_after_tax.tr(),
                                        text:
                                            "${roundDouble((state.interestRate * 100), 2)} %"),
                                  ]);
                            } else {
                              return Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    BuildRow(
                                        title: LocaleKeys.PersumeProfit.tr(),
                                        text: "0"),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 15),
                                      child: BuildRow(
                                          title: LocaleKeys.ExpectedTax.tr(),
                                          text: "0"),
                                    ),
                                    BuildRow(
                                        title: LocaleKeys
                                                .Principal_and_profit_after_tax
                                            .tr(),
                                        text: "0"),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 15),
                                      child: BuildRow(
                                          title:
                                              LocaleKeys.Profit_after_tax.tr(),
                                          text: "0.0%"),
                                    ),
                                  ]);
                            }
                          },
                        ),
                      )),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "${LocaleKeys.Use_to_buy_securities.tr()}?",
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    fontSize: titleSize,
                                    color: Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: GestureDetector(
                                    onTap: () {},
                                    child: Icon(
                                      Icons.info_outline,
                                      size: 10,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 22,
                            ),
                            Row(
                              children: [
                                Text(
                                  "${LocaleKeys.AutomaticallyRenewed.tr()}?",
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    fontSize: titleSize,
                                    color: Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: GestureDetector(
                                    onTap: () {},
                                    child: Icon(
                                      Icons.info_outline,
                                      size: 10,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            CupertinoSwitch(
                                activeColor: ColorConstants().blue1MBKE,
                                value: term.depositType == "F"
                                    ? false
                                    : addToBuyingPower,
                                onChanged: (value) {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  if (term.depositType == "T" ||
                                      term.depositType == "") {
                                    setState(() {
                                      addToBuyingPower = !addToBuyingPower;
                                      addToBuy = addToBuyingPower;
                                      _calculations.addToBuyingPower =
                                          addToBuyingPower;
                                    });
                                  }
                                }),
                            SizedBox(
                              height: 10,
                            ),
                            CupertinoSwitch(
                                activeColor: ColorConstants().blue1MBKE,
                                value: autoRenew,
                                onChanged: (value) {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  setState(() {
                                    autoRenew = !autoRenew;
                                    autoRenewIDeposit = autoRenew;
                                    _calculations.autoRenew = autoRenew;
                                  });
                                }),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.only(top: 30),
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => GuideIDeposit())),
                        child: Row(
                          children: [
                            Text(
                              LocaleKeys.idepositTransactionGuide.tr(),
                              style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: titleSize,
                                color: ColorConstants().blue1MBKE,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: Icon(
                                Icons.info_outline,
                                size: 10,
                                color: ColorConstants().blue1MBKE,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (_key.currentState?.validate() ??
                          true &&
                              term.depositName != "" &&
                              sendController.text.isNotEmpty) {
                        if (term.depositName == "") {
                          showDialog(
                              context: context,
                              builder: (context) => ErrorAlert(
                                    title: LocaleKeys.Please_select_deposit_term
                                        .tr(),
                                  ));
                        } else {
                          showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (context) => LoadIcon(),
                          );
                          IDepositBloc ideposit = IDepositBloc()
                            ..add(GetIDeposit());
                          Timer.periodic(Duration(milliseconds: 100), (timer) {
                            if (ideposit.state is IDepositInitial) {
                            } else {
                              timer.cancel();
                              if (ideposit.state is IDepositError) {
                                var state = ideposit.state as IDepositError;
                                if (state.retCode == "1" &&
                                    state.messageObject != "") {
                                  Navigator.pop(context);
                                  showRegisterCard(context);
                                } else {
                                  checkIDepositSubmit();
                                }
                              } else {
                                checkIDepositSubmit();
                              }
                            }
                          });
                        }
                      }
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 30),
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: (term.depositName != "" &&
                                sendController.text.isNotEmpty)
                            ? ColorConstants().blue1MBKE
                            : ColorConstants().blue1MBKE.withOpacity(0.4),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        LocaleKeys.Continue.tr(),
                        style: GlobalStyles2.boldStyle.copyWith(
                          fontSize: appBarSize,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> showRegisterCard(BuildContext context) {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return SuccessCard(
            tapController: widget.tapController,
            nameCard: LocaleKeys.Register_for_iDeposit_transaction.tr(),
            success: false,
            title: "",
            height: 325,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => RuleIDeposit())),
                child: Text.rich(
                  TextSpan(
                      text: LocaleKeys.Agree_and_confirm_signing.tr(),
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: 15,
                        color: Theme.of(context).primaryColorDark,
                      ),
                      children: [
                        TextSpan(
                          text:
                              " ${LocaleKeys.iDeposit_deposit_management_trust_contract.tr()}",
                          style: GlobalStyles2.normalStyle.copyWith(
                            color: ColorConstants().blue1MBKE,
                            fontSize: 15,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ]),
                  textAlign: TextAlign.center,
                  softWrap: true,
                ),
              ),
            ),
          );
        });
  }

  void checkIDepositSubmit() async {
    if (_key.currentState?.validate() ?? true) {
      if (term.depositName != "") {
        int sendMoney =
            int.parse(sendController.text.toString().replaceAll(",", ""));

        if (sendMoney > balance) {
          Navigator.pop(context);
          showDialog(
              context: context,
              builder: (context) => ErrorAlert(
                    title: LocaleKeys.Max_balance.tr(),
                  ));
        }

        if (sendMoney < term.minAmount!) {
          Navigator.pop(context);
          showDialog(
              context: context,
              builder: (context) => ErrorAlert(
                    title: LocaleKeys.Wrong_amount.tr(),
                  ));
        } else if (sendMoney <= balance) {
          setState(() {
            buttonLoad = true;
          });
          submitIDeposit();

          Timer.periodic(const Duration(milliseconds: 150), (timer) {
            if (iDepositSubmitBloc.state is IDepositInitial) {
            } else {
              if (iDepositSubmitBloc.state is IDepositSubmit) {
                timer.cancel();
                var state = iDepositSubmitBloc.state as IDepositSubmit;
                Navigator.pop(context);
                showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (context) {
                      return CommitSend(
                        money: sendController.text.toString(),
                        caculation: _calculations,
                        otp: state.tokenId,
                        transactionId: state.transactionId,
                      );
                    }).then(
                  (value) {
                    setState(() {
                      buttonLoad = false;
                    });
                    if (value == 1) {
                      setState(() {
                        autoRenewIDeposit = false;
                        addToBuy = false;
                        addToBuyingPower = false;
                        autoRenew = false;
                        selectVar = false;
                        selectVarIdeposit = false;
                        sendController.text = "";
                        searchController.text = "";
                        depositTypeModel = DepositTypeModel();
                        widget.tapController.index = 1;
                        widget.depositTypeBloc = DepositTypeBloc()
                          ..add(
                            LoadDepositType(),
                          );
                      });
                    }
                  },
                );
              } else if (iDepositSubmitBloc.state is IDepositError) {
                timer.cancel();

                var state = iDepositSubmitBloc.state as IDepositError;
                Navigator.pop(context);
                if (state.retCode == "9") {
                  MethodChannel _channel;
                  _channel = const MethodChannel('multiple-flutters');
                  _channel.invokeMethod<void>("turnBack");
                } else if (state.retCode != "0" && state.retCode != "") {
                  if (state.partnerCode != "0" && state.partnerCode != "") {
                    showDialog(
                      context: context,
                      builder: (context) => ErrorAlert(
                          errorText: LocaleKeys.iDeposit_deposit_failed.tr(),
                          title:
                              "${state.messageObject} (${state.partnerCode})"),
                    );
                  } else {
                    showDialog(
                      context: context,
                      builder: (context) =>
                          ErrorAlert(title: LocaleKeys.ECS614.tr()),
                    );
                  }
                } else {
                  showDialog(
                    context: context,
                    builder: (context) => ErrorAlert(
                      title: LocaleKeys.Something_went_wrong.tr(),
                    ),
                  );
                }
                setState(() {
                  buttonLoad = false;
                });
              }
            }
          });
        }
      }
    } else {}
  }

  Container showSelectVar() {
    final List<dynamic> vars = [
      "iDeposit Var",
      "iDeposit Fix",
    ];
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: ColorConstants().blue1MBKE,
          ),
        ),
      ),
      child: PullDownButton(
        onCanceled: () {},
        itemBuilder: (context) => [
          PullDownMenuItem.selectable(
            selected: !selectVar ? true : false,
            onTap: () {
              setState(() {
                selectVar = false;
                selectVarIdeposit = false;
                term = DepositTypeModel();
                termList = data
                    .where((element) => element.depositType == "T")
                    .toList();
              });

              showTermList(context, data).then((value) {
                setState(() {});
                getNewIDepositCalculations();
              });
            },
            title: vars[0],
          ),
          const PullDownMenuDivider(),
          PullDownMenuItem.selectable(
            selected: selectVar ? true : false,
            onTap: () {
              setState(() {
                selectVar = true;
                selectVarIdeposit = true;
                term = DepositTypeModel();
                termList = data
                    .where((element) => element.depositType == "F")
                    .toList();
              });
              showTermList(context, data).then((value) {
                setState(() {});
                getNewIDepositCalculations();
              });
            },
            title: vars[1],
          ),
        ],
        position: PullDownMenuPosition.automatic,
        buttonBuilder: (context, showMenu) => CupertinoButton(
          onPressed: () {
            FocusManager.instance.primaryFocus?.unfocus();
            showMenu();
          },
          padding: EdgeInsets.zero,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                selectVar ? vars[1] : vars[0],
                style: GlobalStyles2.boldStyle.copyWith(
                  color: Theme.of(context).primaryColorDark,
                  fontSize: titleSize,
                ),
              ),
              Icon(
                Icons.arrow_drop_down,
                size: 25,
                color: Theme.of(context).primaryColorDark,
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<dynamic> showTermList(
      BuildContext context, List<DepositTypeModel> listData) {
    setState(() {
      data = listData;
      termList = selectVar
          ? listData.where((element) => element.depositType == "F").toList()
          : listData.where((element) => element.depositType == "T").toList();
      termList = selectVar
          ? data.where((element) => element.depositType == "F").toList()
          : data.where((element) => element.depositType == "T").toList();
    });
    return showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.95,
          child: GestureDetector(
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
              searchTerm();
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                  color: Theme.of(context).dialogBackgroundColor,
                  borderRadius: BorderRadius.circular(14)),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.only(top: 25),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          LocaleKeys.ChosePeriod.tr(),
                          style: GlobalStyles2.boldStyle.copyWith(
                            fontSize: titleSize,
                            color: Theme.of(context).primaryColorDark,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  decoration: BoxDecoration(
                                      color: Theme.of(context).shadowColor,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Theme(
                                    data: Theme.of(context).copyWith(
                                        textSelectionTheme:
                                            TextSelectionThemeData(
                                                selectionColor: Colors.blue)),
                                    child: TextFormField(
                                      onEditingComplete: () {
                                        searchTerm();
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      style: GlobalStyles2.normalStyle.copyWith(
                                        color:
                                            Theme.of(context).primaryColorDark,
                                        fontSize: titleSize,
                                      ),
                                      cursorColor:
                                          Theme.of(context).primaryColorDark,
                                      controller: searchController,
                                      decoration: InputDecoration(
                                        labelStyle:
                                            GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: Theme.of(context)
                                              .primaryColorDark,
                                        ),
                                        hintText: LocaleKeys.Search.tr(),
                                        hintStyle:
                                            GlobalStyles2.normalStyle.copyWith(
                                          color: ColorConstants().grey1IDP,
                                          fontSize: textSize,
                                        ),
                                        border: InputBorder.none,
                                        icon: GestureDetector(
                                          onTap: () {
                                            searchTerm();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: SvgPicture.asset(
                                            'assets/images/svg/search.svg',
                                            color: ColorConstants().grey1IDP,
                                          ),
                                        ),
                                        suffixIcon: SvgPicture.asset(
                                          'assets/images/svg/microphone.svg',
                                          color: ColorConstants().grey1IDP,
                                        ),
                                        suffixIconConstraints: BoxConstraints(
                                          maxHeight: 16,
                                          maxWidth: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(left: 10),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                    setState(() {});
                                  },
                                  child: Text(
                                    LocaleKeys.Cancel.tr(),
                                    style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().blue1MBKE,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Divider(
                            thickness: 0.1,
                            color: ColorConstants().grey10MBKE,
                          ),
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: isLoad
                        ? LoadIcon()
                        : Card(
                            elevation: 2,
                            color: Theme.of(context).dialogBackgroundColor,
                            child: termList.length == 0
                                ? Text(
                                    LocaleKeys.No_data_to_display.tr(),
                                    style: GlobalStyles.normalStyle,
                                  )
                                : ListView.builder(
                                    itemCount: termList.length,
                                    itemBuilder: (context, index) {
                                      String minAmount = processNumber(
                                          termList[index].minAmount.toString());
                                      String title =
                                          "${termList[index].depositTerm} ${LocaleKeys.days.tr()} (${termList[index].interestRate}%/${LocaleKeys.year.tr()} - ${LocaleKeys.minimum_value.tr()} $minAmount) ";
                                      return GestureDetector(
                                        onTap: () => setState(() {
                                          setState(() {
                                            depositTypeModel = termList[index];
                                            term = termList[index];
                                            getNewIDepositCalculations();
                                            if (term.depositType == "F") {
                                              addToBuyingPower = true;
                                            }
                                            DepositTypeModel x =
                                                termList[index];
                                            //

                                            _calculations.rate = x.interestRate;
                                            _calculations.termDate =
                                                x.depositTerm;
                                            termList = [];
                                            termList = selectVar
                                                ? data
                                                    .where((element) =>
                                                        element.depositType ==
                                                        "F")
                                                    .toList()
                                                : data
                                                    .where((element) =>
                                                        element.depositType ==
                                                        "T")
                                                    .toList();
                                          });
                                          Navigator.pop(context);
                                        }),
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 15,
                                          ),
                                          decoration: BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                width: 0.5,
                                                color:
                                                    ColorConstants().grey10MBKE,
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  title,
                                                  style: GlobalStyles
                                                      .normalStyle
                                                      .copyWith(
                                                    color: Theme.of(context)
                                                        .primaryColorDark,
                                                    fontSize: titleSize,
                                                  ),
                                                  softWrap: true,
                                                  textAlign: TextAlign.left,
                                                  maxLines: 2,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 20,
                                              ),
                                              term.depositName == ""
                                                  ? Container()
                                                  : termList[index]
                                                              .depositCode ==
                                                          term.depositCode
                                                      ? SvgPicture.asset(
                                                          'assets/images/svg/checked.svg',
                                                        )
                                                      : Container(),
                                            ],
                                          ),
                                        ),
                                      );
                                    }),
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
