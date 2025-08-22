import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/ideposit/model/withdraw.dart';
import 'package:msvn/src/screens/ideposit/widget/confirmWithdraw.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/src/widgets/currency_input_formatter.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:shared/modules/ideposit/model/ideposit_model.dart';

class WithdrawiDeposit extends StatefulWidget {
  @override
  State<WithdrawiDeposit> createState() => _WithdrawiDepositState();
  IDepositModel iDepositModel;
  WithdrawiDeposit({required this.iDepositModel});
}

class _WithdrawiDepositState extends State<WithdrawiDeposit> {
  GlobalKey<FormState> _key = GlobalKey<FormState>();
  TextEditingController _controller = TextEditingController();
  late IDepositBloc idepositBloc;
  late IDepositBloc submitBloc;

  bool continueLoad = false;
  bool confirmLoad = false;
  String otp = "";
  int amount = 0;
  Withdraw withdraw_ideposit = Withdraw();

  void getIDepositWithdraw() {
    setState(() {
      amount = _controller.text == ""
          ? 0
          : int.parse(_controller.text.replaceAll(",", ""));
    });

    idepositBloc = IDepositBloc()
      ..add(GetIDepositWithdraw(
          amount: amount,
          contractId: widget.iDepositModel.contractID.toString()));
    Timer.periodic(Duration(milliseconds: 500), (timer) {
      if (idepositBloc.state is IDepositWithdraw) {
        timer.cancel();
        var state = idepositBloc.state as IDepositWithdraw;
        setState(() {
          withdraw_ideposit.interestRate = state.interestRate;
          withdraw_ideposit.interestValue = state.interestValue;
          withdraw_ideposit.termInDays = state.termInDays;
          withdraw_ideposit.totalNetValue = state.totalNetValue;
          withdraw_ideposit.totalVat = state.totalVat;
        });
      } else if (idepositBloc.state is IDepositError) {
        timer.cancel();
        var state = idepositBloc.state as IDepositError;
        if (state.retCode != "0" && state.retCode != "") {
          if (state.partnerCode != "0" && state.partnerCode != "") {
            showDialog(
              context: context,
              builder: (context) => ErrorAlert(
                  title: "${state.messageObject} (${state.partnerCode})"),
            ).then((value) => Navigator.pop(context));
          } else {
            showDialog(
              context: context,
              builder: (context) => ErrorAlert(title: LocaleKeys.ECS614.tr()),
            ).then((value) => Navigator.pop(context));
          }
        } else {
          showDialog(
            context: context,
            builder: (context) => ErrorAlert(
              title: LocaleKeys.Something_went_wrong.tr(),
            ),
          ).then((value) => Navigator.pop(context));
        }
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getIDepositWithdraw();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Container(
          width: double.infinity,
          height: 40,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 0.5,
                color: Theme.of(context).hintColor,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: (() => Navigator.pop(context)),
                child: Row(
                  children: [
                    Icon(
                      Icons.arrow_back_ios,
                      size: appBarSize,
                      color: ColorConstants().blue1MBKE,
                    ),
                    Text(
                      LocaleKeys.Detail.tr(),
                      style: GlobalStyles2.normalStyle.copyWith(
                        color: ColorConstants().blue1MBKE,
                        fontSize: appBarSize,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                LocaleKeys.iDeposit_withdraw.tr(),
                style: GlobalStyles2.boldStyle.copyWith(
                    color: Theme.of(context).primaryColorDark,
                    fontSize: appBarSize,
                    fontWeight: FontWeight.w700),
              ),
              Container(
                height: 1,
                width: 70,
              )
            ],
          ),
        ),
      ),
      body: Container(
        child: GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
            // getIDepositWithdraw();
          },
          child: Container(
            padding: EdgeInsets.only(top: 30, bottom: 20, left: 18, right: 18),
            child: Form(
              key: _key,
              child: SingleChildScrollView(
                child: Container(
                  height: GetSize().getHeight(context) * 0.8,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/images/svg/walet.svg',
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    LocaleKeys.Balance_can_be_withdrawn.tr(),
                                    style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                  ),
                                ],
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _controller.text = processNumber(widget
                                        .iDepositModel.balance
                                        .toString());
                                  });
                                  getIDepositWithdraw();
                                },
                                child: Text(
                                  processNumber(
                                      widget.iDepositModel.balance.toString()),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    fontSize: textSize,
                                    color: Theme.of(context).primaryColorDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Theme(
                            data: Theme.of(context).copyWith(
                                textSelectionTheme: TextSelectionThemeData(
                                    selectionColor: Colors.blue)),
                            child: TextFormField(
                              onChanged: (value) => getIDepositWithdraw(),
                              onFieldSubmitted: (value) {
                                getIDepositWithdraw();
                              },
                              // maxLength:15,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly,
                                NumericTextFormatter(
                                    maxValue: widget.iDepositModel.balance!)
                              ],
                              cursorColor: Theme.of(context).primaryColorDark,
                              controller: _controller,
                              validator: (value) => value!.isEmpty ? "" : null,
                              textAlign: TextAlign.center,
                              style: GlobalStyles2.boldStyle.copyWith(
                                color: Theme.of(context).primaryColorDark,
                                fontSize: appBarSize + 10,
                              ),
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      width: 1,
                                      color: ColorConstants().blue1MBKE),
                                ),
                                counterText: "",
                                hintText:
                                    LocaleKeys.Enter_withdrawal_amount.tr(),
                                hintStyle: GlobalStyles2.boldStyle.copyWith(
                                  color: ColorConstants().grey1MBKE,
                                  fontSize: appBarSize + 10,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Container(
                              padding: const EdgeInsets.all(10),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Theme.of(context).shadowColor,
                              ),
                              child: BlocBuilder<IDepositBloc, IDepositState>(
                                bloc: idepositBloc,
                                builder: (context, state) {
                                  if (state is IDepositWithdraw) {
                                    return Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        BuildRow(
                                            title: LocaleKeys
                                                .Early_withdrawal_profit.tr(),
                                            text:
                                                "${roundDouble((state.interestRate), 2)}%"),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          child: BuildRow(
                                              title: LocaleKeys
                                                  .Number_of_holding_days.tr(),
                                              text:
                                                  state.termInDays.toString()),
                                        ),
                                        BuildRow(
                                            title: LocaleKeys
                                                .Real_interest_received.tr(),
                                            text: processNumber(state
                                                .interestValue
                                                .toString())),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          child: BuildRow(
                                              title: LocaleKeys.Tax.tr(),
                                              text: processNumber(
                                                  state.totalVat.toString())),
                                        ),
                                        BuildRow(
                                            title: LocaleKeys
                                                .Num_of_stock_received.tr(),
                                            text: processNumber(state
                                                .totalNetValue
                                                .toString())),
                                      ],
                                    );
                                  } else {
                                    return Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        BuildRow(
                                            title: LocaleKeys
                                                .Early_withdrawal_profit.tr(),
                                            text: "_%"),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          child: BuildRow(
                                              title: LocaleKeys
                                                  .Number_of_holding_days.tr(),
                                              text: "_"),
                                        ),
                                        BuildRow(
                                            title: LocaleKeys
                                                .Real_interest_received.tr(),
                                            text: "_"),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15),
                                          child: BuildRow(
                                              title: LocaleKeys.Tax.tr(),
                                              text: "_"),
                                        ),
                                        BuildRow(
                                            title: LocaleKeys
                                                .Num_of_stock_received.tr(),
                                            text: "_"),
                                      ],
                                    );
                                  }
                                },
                              )),
                        ],
                      ),
                      Container(
                        alignment: Alignment.bottomCenter,
                        child: continueLoad
                            ? Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 20),
                                child: SizedBox(
                                  width: 30,
                                  height: 30,
                                  child: CircularProgressIndicator(
                                    color: ColorConstants().blue1MBKE,
                                  ),
                                ),
                              )
                            : Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 20),
                                child: CustomButton(
                                  width: double.infinity,
                                  color: _controller.text != ""
                                      ? ColorConstants().blue1MBKE
                                      : ColorConstants()
                                          .blue1MBKE
                                          .withOpacity(0.4),
                                  title: LocaleKeys.Continue.tr(),
                                  function: () async {
                                    if (_key.currentState?.validate() ?? true) {
                                      setState(() {
                                        continueLoad = true;
                                      });
                                      submitBloc = IDepositBloc()
                                        ..add(SubmitIDepositWithdraw(
                                            amount: amount,
                                            contractId: widget
                                                .iDepositModel.contractID!));
                                      Timer.periodic(
                                          Duration(milliseconds: 500), (timer) {
                                        if (submitBloc.state
                                            is IDepositSubmit) {
                                          timer.cancel();
                                          var state = submitBloc.state
                                              as IDepositSubmit;
                                          showDialog(
                                              barrierDismissible: false,
                                              context: context,
                                              builder: (context) {
                                                return ConfirmWithdraw(
                                                  money: _controller.text,
                                                  transactionId:
                                                      state.transactionId,
                                                  withdraw_ideposit:
                                                      withdraw_ideposit,
                                                );
                                              }).then((value) {
                                            setState(() {
                                              continueLoad = false;
                                            });
                                            if (value == 1) {
                                              Navigator.pop(context, 1);
                                            }
                                          });
                                        } else if (submitBloc.state
                                            is IDepositError) {
                                          timer.cancel();

                                          var state =
                                              submitBloc.state as IDepositError;

                                          if (state.retCode != "0" &&
                                              state.retCode != "") {
                                            if (state.partnerCode != "0" &&
                                                state.partnerCode != "") {
                                              showDialog(
                                                context: context,
                                                builder: (context) => ErrorAlert(
                                                    title:
                                                        "${state.messageObject} (${state.partnerCode})"),
                                              );
                                            } else {
                                              showDialog(
                                                context: context,
                                                builder: (context) =>
                                                    ErrorAlert(
                                                        title: LocaleKeys.ECS614
                                                            .tr()),
                                              );
                                            }
                                          } else {
                                            showDialog(
                                              context: context,
                                              builder: (context) => ErrorAlert(
                                                title: LocaleKeys
                                                    .Something_went_wrong.tr(),
                                              ),
                                            );
                                          }
                                          setState(() {
                                            continueLoad = false;
                                          });
                                        }
                                      });
                                    }
                                  },
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
