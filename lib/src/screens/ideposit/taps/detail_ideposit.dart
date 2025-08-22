import 'dart:async';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/ideposit/taps/withdraw_ideposit.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/screens/ideposit/widget/success_card.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared/modules/ideposit/model/ideposit_model.dart';
import 'package:shared/globals.dart' as globals;
import 'package:shared_preferences/shared_preferences.dart';

class DetailiDeposit extends StatefulWidget {
  IDepositBloc idepositBloc;
  DetailiDeposit({
    Key? key,
    required this.item,
    required this.idepositBloc,
  }) : super(key: key);
  IDepositModel item;
  @override
  State<DetailiDeposit> createState() => _DetailiDepositState();
}

bool addToBuyingPower = false;
bool autoRenew = false;

String transactionId = "";

class _DetailiDepositState extends State<DetailiDeposit> {
  @override
  void initState() {
    super.initState();
    // idepositBloc = IDepositBloc()..add(GetIDeposit());
    setState(() {
      addToBuyingPower = widget.item.addToBuyingPower!;
      autoRenew = widget.item.autoRenew!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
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
                      onTap: (() => Navigator.pop(
                            context,
                          )),
                      child: Row(
                        children: [
                          Icon(
                            Icons.arrow_back_ios,
                            size: appBarSize,
                            color: ColorConstants().blue1MBKE,
                          ),
                          Text(
                            LocaleKeys.Manegement.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                              color: ColorConstants().blue1MBKE,
                              fontSize: appBarSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      LocaleKeys.iDeposit_detail.tr(),
                      style: GlobalStyles2.boldStyle.copyWith(
                          color: Theme.of(context).primaryColorDark,
                          fontSize: appBarSize,
                          fontWeight: FontWeight.w700),
                    ),
                    Container(
                      width: 50,
                      height: 1,
                    ),
                  ],
                ),
              ),
              elevation: 10.0,
              automaticallyImplyLeading: false,
              expandedHeight: 50,
              floating: true,
              snap: true,
            ),
          ];
        },
        body: Container(
          child: Stack(
            children: <Widget>[
              Align(
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  "assets/images/svg/back_ground_icon1.svg",
                  fit: BoxFit.cover,
                  color: Theme.of(context).shadowColor,
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  "assets/images/svg/back_ground_icon2.svg",
                  color: Theme.of(context).shadowColor,
                  width: 100,
                  height: 100,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 30),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(vertical: 25),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Theme.of(context).shadowColor,
                                border: Border.all(
                                  width: 1,
                                  color: ColorConstants().grey12MBKE,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    LocaleKeys.Balance.tr(),
                                    style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: Theme.of(context).hintColor,
                                    ),
                                  ),
                                  Text(
                                    processNumber(
                                        widget.item.originalAmount.toString()),
                                    style: GlobalStyles2.boldStyle.copyWith(
                                      fontSize: appBarSize + 10,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 25, left: 25, right: 25),
                            child: Column(
                              children: [
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.PersumeProfit.tr(),
                                  text: processNumber(widget
                                      .item.totalInterestValue
                                      .toString()),
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                    fontWeight: FontWeight.w300,
                                    title: LocaleKeys.Profit.tr(),
                                    text:
                                        "${widget.item.interestRate}%/${LocaleKeys.year.tr()}",
                                    colorText:
                                        Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.ExpectedTax.tr(),
                                  text: processNumber(widget.item.vATAmount
                                      .roundToDouble()
                                      .toString()),
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                    title: LocaleKeys
                                        .Principal_and_profit_after_tax.tr(),
                                    text: processNumber((widget
                                                .item.originalAmount! +
                                            widget.item.totalInterestValue! -
                                            widget.item.vATAmount)
                                        .roundToDouble()
                                        .toString()),
                                    colorText:
                                        Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.SendDate.tr(),
                                  text: convertDate(
                                      widget.item.openDate.toString()),
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                    fontWeight: FontWeight.w300,
                                    title: LocaleKeys.Period.tr(),
                                    text:
                                        "${widget.item.term} ${LocaleKeys.days.tr()}",
                                    colorText:
                                        Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.ExpiredDate.tr(),
                                  text: convertDate(
                                      widget.item.toDate.toString()),
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                    fontWeight: FontWeight.w300,
                                    title: LocaleKeys.iDepositType.tr(),
                                    text: widget.item.idepositType.toString(),
                                    colorText:
                                        Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.iDeposit_number.tr(),
                                  text: widget.item.contractID.toString(),
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(top: 20),
                                          child: Row(
                                            children: [
                                              Text(
                                                "${LocaleKeys.Use_to_buy_securities.tr()}?",
                                                style: GlobalStyles2.normalStyle
                                                    .copyWith(
                                                  fontSize: textSize,
                                                  color: Theme.of(context)
                                                      .primaryColorDark,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: 8),
                                                child: GestureDetector(
                                                  onTap: () {},
                                                  child: Icon(
                                                    Icons.info_outline,
                                                    size: 10,
                                                    color: Theme.of(context)
                                                        .primaryColorDark,
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 30,
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              "${LocaleKeys.AutomaticallyRenewed.tr()}?",
                                              style: GlobalStyles2.normalStyle
                                                  .copyWith(
                                                fontSize: textSize,
                                                color: Theme.of(context)
                                                    .primaryColorDark,
                                              ),
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 8),
                                              child: GestureDetector(
                                                onTap: () {},
                                                child: Icon(
                                                  Icons.info_outline,
                                                  size: 10,
                                                  color: Theme.of(context)
                                                      .primaryColorDark,
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(
                                              top: 20, bottom: 20),
                                          child: CupertinoSwitch(
                                              activeColor:
                                                  ColorConstants().blue1MBKE,
                                              value: addToBuyingPower,
                                              onChanged: (value) {
                                                if (widget.item
                                                        .idepositTypeCode ==
                                                    "T") {
                                                  widget.idepositBloc
                                                    ..add(ControlBuyingPower(
                                                        contractId: widget
                                                            .item.contractID
                                                            .toString(),
                                                        enable:
                                                            !addToBuyingPower));

                                                  showDialog(
                                                    barrierDismissible: false,
                                                    context: context,
                                                    builder: (context) =>
                                                        LoadIcon(),
                                                  );

                                                  Timer.periodic(
                                                      Duration(
                                                          milliseconds: 5000),
                                                      (timer) {
                                                    if (widget
                                                            .idepositBloc.state
                                                        is IDepositInitial) {
                                                    } else {
                                                      if (widget.idepositBloc
                                                              .state
                                                          is IDepositSubmit) {
                                                        Navigator.pop(context);
                                                        timer.cancel();
                                                        var state = widget
                                                                .idepositBloc
                                                                .state
                                                            as IDepositSubmit;

                                                        setState(() {
                                                          transactionId = state
                                                              .transactionId;
                                                        });

                                                        showDialog(
                                                          barrierDismissible:
                                                              false,
                                                          context: context,
                                                          builder: (context) =>
                                                              ConfirmChangeOption(
                                                            title: LocaleKeys
                                                                    .Information_changes
                                                                .tr(),
                                                            transactionId:
                                                                transactionId,
                                                          ),
                                                        ).then((value) {
                                                          if (value == 1)
                                                            setState(() {
                                                              addToBuyingPower =
                                                                  !addToBuyingPower;
                                                            });
                                                        });
                                                      } else {
                                                        if (widget.idepositBloc
                                                                .state
                                                            is IDepositError) {
                                                          timer.cancel();
                                                          Navigator.pop(
                                                              context);

                                                          var state = widget
                                                                  .idepositBloc
                                                                  .state
                                                              as IDepositError;
                                                          if (state.retCode ==
                                                              "9") {
                                                            SystemNavigator
                                                                .pop();
                                                          }
                                                          // Navigator.pop(context);
                                                          if (state.retCode !=
                                                                  "0" &&
                                                              state.retCode !=
                                                                  "") {
                                                            if (state.partnerCode !=
                                                                    "0" &&
                                                                state.partnerCode !=
                                                                    "") {
                                                              showDialog(
                                                                context:
                                                                    context,
                                                                builder: (context) =>
                                                                    ErrorAlert(
                                                                        title:
                                                                            "${state.messageObject} (${state.partnerCode})"),
                                                              );
                                                            } else {
                                                              showDialog(
                                                                context:
                                                                    context,
                                                                builder: (context) =>
                                                                    ErrorAlert(
                                                                        title: LocaleKeys
                                                                            .ECS614
                                                                            .tr()),
                                                              );
                                                            }
                                                          } else {
                                                            showDialog(
                                                              context: context,
                                                              builder:
                                                                  (context) =>
                                                                      ErrorAlert(
                                                                title: LocaleKeys
                                                                        .Something_went_wrong
                                                                    .tr(),
                                                              ),
                                                            );
                                                          }
                                                        }
                                                      }
                                                    }
                                                  });
                                                }
                                              }),
                                        ),
                                        CupertinoSwitch(
                                          activeColor:
                                              ColorConstants().blue1MBKE,
                                          value: autoRenew,
                                          onChanged: (value) {
                                            widget.idepositBloc
                                              ..add(ControlAutoRenew(
                                                  contractId: widget
                                                      .item.contractID
                                                      .toString(),
                                                  enable: !autoRenew));
                                            showDialog(
                                              barrierDismissible: false,
                                              context: context,
                                              builder: (context) => LoadIcon(),
                                            );
                                            Timer.periodic(
                                                Duration(milliseconds: 500),
                                                (timer) {
                                              if (widget.idepositBloc.state
                                                  is IDepositInitial) {
                                              } else {
                                                if (widget.idepositBloc.state
                                                    is IDepositSubmit) {
                                                  timer.cancel();
                                                  var state = widget
                                                      .idepositBloc
                                                      .state as IDepositSubmit;

                                                  setState(() {
                                                    transactionId =
                                                        state.transactionId;
                                                  });
                                                  Navigator.pop(context);
                                                  showDialog(
                                                      barrierDismissible: false,
                                                      context: context,
                                                      builder: (context) =>
                                                          ConfirmChangeOption(
                                                            typeAuto: true,
                                                            title: LocaleKeys
                                                                    .Information_changes
                                                                .tr(),
                                                            transactionId:
                                                                transactionId,
                                                          )).then((value) {
                                                    if (value == 1) {
                                                      setState(() {
                                                        autoRenew = !autoRenew;
                                                      });
                                                    }
                                                  });
                                                } else {
                                                  if (widget.idepositBloc.state
                                                      is IDepositError) {
                                                    timer.cancel();
                                                    var state = widget
                                                        .idepositBloc
                                                        .state as IDepositError;
                                                    Navigator.pop(context);
                                                    if (state.retCode == "9") {
                                                      MethodChannel _channel;
                                                      _channel =
                                                          const MethodChannel(
                                                              'multiple-flutters');
                                                      _channel.invokeMethod<
                                                          void>("turnBack");
                                                    }
                                                    if (state.retCode != "0" &&
                                                        state.retCode != "") {
                                                      if (state.partnerCode !=
                                                              "0" &&
                                                          state.partnerCode !=
                                                              "") {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) =>
                                                              ErrorAlert(
                                                                  title:
                                                                      "${state.messageObject} (${state.partnerCode})"),
                                                        );
                                                      } else {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) =>
                                                              ErrorAlert(
                                                                  title:
                                                                      LocaleKeys
                                                                          .ECS614
                                                                          .tr()),
                                                        );
                                                      }
                                                    } else {
                                                      showDialog(
                                                        context: context,
                                                        builder: (context) =>
                                                            ErrorAlert(
                                                          title: LocaleKeys
                                                                  .Something_went_wrong
                                                              .tr(),
                                                        ),
                                                      );
                                                    }
                                                  }
                                                }
                                              }
                                            });
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 30, horizontal: 25),
                        child: CustomButton(
                          width: double.infinity,
                          color: ColorConstants().blue1MBKE,
                          title: LocaleKeys.iDeposit_withdraw.tr(),
                          function: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => WithdrawiDeposit(
                                  iDepositModel: widget.item,
                                ),
                              ),
                            ).then((value) {
                              if (value == 1) {
                                setState(() {});
                                Navigator.pop(context, 1);
                              }
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class ConfirmChangeOption extends StatefulWidget {
  ConfirmChangeOption({
    this.height = 300,
    required this.title,
    required this.transactionId,
    this.typeAuto = false,
    Key? key,
  }) : super(key: key);
  double height;
  final String transactionId;
  final String title;
  bool typeAuto;
  @override
  State<ConfirmChangeOption> createState() => _ConfirmChangeOptionState();
}

class _ConfirmChangeOptionState extends State<ConfirmChangeOption> {
  bool select = false;
  bool show = true;
  bool _onEditing = true;
  bool isLoad = false;
  String _code = "";
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  TextEditingController pinController = TextEditingController();
  late IDepositBloc iDepositBloc;
  String titleChange = "";
  String titleSuccess = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    bool turnOn = widget.typeAuto ? !autoRenew : !addToBuyingPower;
    if (widget.typeAuto) {
      setState(() {
        titleChange = turnOn
            ? LocaleKeys.Auto_renew_ideposit.tr()
            : LocaleKeys.Do_not_auto_renew_ideposit.tr();
        titleSuccess = turnOn
            ? LocaleKeys.Automatic_renewal_of_successful_deposit.tr()
            : LocaleKeys.NO_automatic_renewal_of_successful_deposit.tr();
      });
    } else {
      setState(() {
        titleChange = turnOn
            ? LocaleKeys.Use_iDeposit_to_buy_securities.tr()
            : LocaleKeys.DO_NOT_use_iDeposit_to_buy_securities.tr();
        titleSuccess = turnOn
            ? LocaleKeys.Use_iDeposit_for_successful_purchase.tr()
            : LocaleKeys.DO_NOT_use_iDeposit_for_successful_purchase.tr();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
              child: Container(
                width: double.infinity,
                height: double.infinity,
              )),
        ),
        Dialog(
          backgroundColor:
              Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
          insetPadding: EdgeInsets.only(
            left: 20,
            right: 20,
          ),
          child: GestureDetector(
            child: Form(
              key: _key,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 20,
                    ),
                    // height: widget.height,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            child: Column(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      LocaleKeys.Information_changes.tr(),
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontWeight: FontWeight.w300,
                                          fontSize: textSize,
                                          color: ColorConstants().blue1MBKE),
                                      textAlign: TextAlign.left,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          top: 10, bottom: 15),
                                      child: Text(
                                        titleChange,
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: appBarSize + 5,
                                            color: Theme.of(context)
                                                .primaryColorDark),
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          //verification
                          Column(
                            children: [
                              // globals.otpType == "15"
                              //     ? inputPin(context)
                              //     :
                              inputOtp(context),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: CustomButton(
                                        fontSize: textSize - 1,
                                        color: Theme.of(context).shadowColor,
                                        width: double.infinity,
                                        title: LocaleKeys.Cancel.tr(),
                                        function: () {
                                          Navigator.pop(context, 0);
                                        }),
                                  ),
                                  SizedBox(
                                    width: 15,
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: isLoad
                                        ? Container(
                                            alignment: Alignment.center,
                                            width: double.infinity,
                                            height: 50,
                                            child: SizedBox(
                                              width: 30,
                                              height: 30,
                                              child: CircularProgressIndicator(
                                                color:
                                                    ColorConstants().blue1MBKE,
                                              ),
                                            ),
                                          )
                                        : CustomButton(
                                            fontSize: textSize - 1,
                                            color: (_code.length == 6 ||
                                                    pinController
                                                        .text.isNotEmpty)
                                                ? ColorConstants().blue1MBKE
                                                : ColorConstants()
                                                    .blue1MBKE
                                                    .withOpacity(0.4),
                                            width: double.infinity,
                                            enable: _code.length == 6
                                                ? true
                                                : false,
                                            title: LocaleKeys.Verify.tr(),
                                            function: () {
                                              if (_code.length == 6 ||
                                                  pinController
                                                      .text.isNotEmpty) {
                                                checkInput(
                                                    context,
                                                    globals.otpType == "16"
                                                        ? _code
                                                        : pinController.text);
                                              }
                                            },
                                          ),
                                  ),
                                ],
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

// xac thuc voi otp
  Column inputOtp(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          LocaleKeys.VerificationCode.tr(),
          style: GlobalStyles2.normalStyle.copyWith(
            color: ColorConstants().blue1MBKE,
            fontSize: textSize - 1,
            fontStyle: FontStyle.italic,
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 20, bottom: 30, left: 30, right: 30),
          child: Form(
            child: PinCodeTextField(
              appContext: context,
              pastedTextStyle: TextStyle(
                color: Colors.green.shade600,
                fontWeight: FontWeight.bold,
              ),
              length: 6,
              obscureText: false,
              obscuringCharacter: '*',
              animationType: AnimationType.fade,
              validator: (v) {},
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.underline,
                borderRadius: BorderRadius.circular(5),
                fieldHeight: 45,
                fieldWidth: 35,
                inactiveFillColor:
                    Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
                inactiveColor: Colors.white,
                selectedColor: ColorConstants().blue1MBKE,
                selectedFillColor:
                    Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
                activeFillColor:
                    Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
                activeColor: Colors.white,
              ),
              cursorColor:
                  Theme.of(context).dialogBackgroundColor.withOpacity(0.5),

              animationDuration: Duration(milliseconds: 300),
              textStyle: GlobalStyles2.normalStyle.copyWith(
                fontSize: 25,
                color: Colors.white,
              ),
              // backgroundColor: Color,
              enableActiveFill: true,

              keyboardType: TextInputType.number,
              boxShadows: [
                BoxShadow(
                  offset: Offset(0, 1),
                  color: Colors.black12,
                  blurRadius: 10,
                )
              ],
              onCompleted: (v) {
                setState(() {
                  _code = v;
                });
                if (_code.length == 6) {
                  checkInput(context, _code);
                }
              },

              onChanged: (value) {
                setState(() {
                  _code = value;
                });
                if (!_onEditing) {
                  FocusScope.of(context).unfocus();
                }
              },
              beforeTextPaste: (text) {
                print("Allowing to paste $text");
                //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                //but you can show anything you want here, like your pop up saying wrong paste format or etc
                return true;
              },
            ),
          ),
        ),
      ],
    );
  }

//xac thuc voi pin
  Column inputPin(BuildContext context) {
    return Column(
      children: [
        Text(
          LocaleKeys.Pincode.tr(),
          style: GlobalStyles2.normalStyle.copyWith(
            color: ColorConstants().blue1MBKE,
            fontSize: 15,
            fontStyle: FontStyle.italic,
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 15, bottom: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(right: 10),
                  child: Theme(
                    data: Theme.of(context).copyWith(
                        textSelectionTheme: TextSelectionThemeData(
                            selectionColor: Colors.blue)),
                    child: TextFormField(
                      onChanged: (value) => setState(() {}),
                      validator: (value) => value!.isEmpty ? "" : null,
                      controller: pinController,
                      obscureText: show,
                      cursorColor: Theme.of(context).primaryColorDark,
                      keyboardType: TextInputType.number,
                      style: GlobalStyles2.normalStyle.copyWith(
                        color: Theme.of(context).primaryColorDark,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                          suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            show = !show;
                          });
                        },
                        icon: Icon(
                          show
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: Theme.of(context).primaryColorDark,
                        ),
                      )),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Text(
                    LocaleKeys.Save_Pin.tr(),
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: 15,
                      color: Theme.of(context).primaryColorDark,
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  CupertinoSwitch(
                    value: select,
                    activeColor: ColorConstants().blue1MBKE,
                    onChanged: (value) async {
                      SharedPreferences pref =
                          await SharedPreferences.getInstance();
                      if (value) {
                        pref.remove("pinCode");
                        pref.setString("pinCode", pinController.text);
                      } else {
                        pref.remove("pinCode");
                      }
                    },
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  void checkInput(BuildContext context, String confirmCode) {
    if (_key.currentState?.validate() ?? true) {
      setState(() {
        isLoad = true;
      });
      iDepositBloc = IDepositBloc()
        ..add(ConfirmIDepositTran(
            transactionId: widget.transactionId, confirmCode: confirmCode));
      Timer.periodic(Duration(milliseconds: 500), (timer) {
        if (iDepositBloc.state is IDepositInitial) {
        } else {
          if (iDepositBloc.state is IDepositConfirm) {
            timer.cancel();
            setState(() {
              isLoad = false;
            });
            var state = iDepositBloc.state as IDepositConfirm;
            if (state.success == "True") {
              Navigator.pop(context, 1);
              showDialog(
                context: context,
                builder: (context) => SuccessCard(
                  height: 342,
                  title: LocaleKeys.Successfully_changed_information.tr(),
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      titleSuccess,
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: Theme.of(context).primaryColorDark,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            } else {
              showDialog(
                context: context,
                builder: (context) => ErrorAlert(
                  title:
                      (state.errorMessage != "" || state.errorMessage != "null")
                          ? state.errorMessage
                          : LocaleKeys.ECS016.tr(),
                ),
              );
            }
          } else {
            timer.cancel();
            setState(() {
              isLoad = false;
            });
            var state = iDepositBloc.state as IDepositError;

            if (state.retCode != "0" && state.retCode != "") {
              if (state.partnerCode != "0" && state.partnerCode != "") {
                showDialog(
                  context: context,
                  builder: (context) => ErrorAlert(
                      title: "${state.messageObject} (${state.partnerCode})"),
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
          }
        }
      });
    } else {
      showDialog(
          context: context,
          builder: (context) => ErrorAlert(title: LocaleKeys.ECS507.tr()));
    }
  }
}
