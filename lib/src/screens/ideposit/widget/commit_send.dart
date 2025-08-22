import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/ideposit/model/caculation.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/src/screens/ideposit/widget/success_card.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared/globals.dart';

class CommitSend extends StatefulWidget {
  CommitSend({
    Key? key,
    required this.money,
    required this.caculation,
    required this.otp,
    required this.transactionId,
  }) : super(key: key);
  String money;
  final Calculations caculation;
  final String otp;
  final String transactionId;
  // TextEditingController sendController;

  @override
  State<CommitSend> createState() => _CommitCardState();
}

class _CommitCardState extends State<CommitSend> {
  bool _onEditing = true;
  bool isLoad = false;
  String _code = "";
  late IDepositBloc iDepositBloc;
  late IDepositBloc infomationBloc;
  String name = "_";
  late TextEditingController otpController;
  final FocusNode _nodeText1 = FocusNode();
  Color focusedBorderColor = Color.fromRGBO(23, 171, 144, 1);
  Color fillColor = Color.fromRGBO(243, 246, 249, 0);
  Color borderColor = Color.fromRGBO(23, 171, 144, 0.4);

  final pinController = TextEditingController();
  final focusNode = FocusNode();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    otpController = TextEditingController();
    infomationBloc = IDepositBloc()..add(RegistrationInfomation());
    Timer.periodic(Duration(milliseconds: 100), (timer) {
      if (infomationBloc.state is IDepositRegistrationInfomation) {
        timer.cancel();
        var state = infomationBloc.state as IDepositRegistrationInfomation;
        setState(() {
          name = state.fullName.toString().toUpperCase();
        });
      }
    });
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
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
            child: Dialog(
              insetAnimationDuration: Duration(microseconds: 500),
              insetAnimationCurve: Curves.bounceInOut,
              backgroundColor:
                  Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
              insetPadding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                // bottom: 188,
              ),
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: 17,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: Column(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  LocaleKeys.Sender_name.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    color: ColorConstants().blue1MBKE,
                                    fontSize: textSize,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    name,
                                    style: GlobalStyles2.boldStyle.copyWith(
                                      color: Theme.of(context).primaryColorDark,
                                      fontSize: titleSize,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  LocaleKeys.TransferAmount.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    color: ColorConstants().blue1MBKE,
                                    fontSize: textSize,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    widget.money,
                                    style: GlobalStyles2.boldStyle.copyWith(
                                      color: Theme.of(context).primaryColorDark,
                                      fontSize: titleSize + 8,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 12),
                            padding: const EdgeInsets.only(
                                top: 6, bottom: 6, left: 16, right: 16),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: Theme.of(context)
                                  .shadowColor
                                  .withOpacity(0.4),
                            ),
                            child: Column(children: [
                              BuildRow(
                                  title: LocaleKeys.Profit.tr(),
                                  text:
                                      "${widget.caculation.rate!}%/${LocaleKeys.year.tr()}"),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5),
                                child: BuildRow(
                                  title: LocaleKeys
                                      .Principal_and_profit_after_tax.tr(),
                                  text: processNumber(widget
                                      .caculation.totalNetValue
                                      .toString()),
                                ),
                              ),
                              BuildRow(
                                  title: LocaleKeys.Tenor.tr(),
                                  text:
                                      "${widget.caculation.termDate} ${LocaleKeys.days.tr()}"),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5),
                                child: BuildRow(
                                    title: LocaleKeys.DateDue.tr(),
                                    text: convertDate(
                                        widget.caculation.toDate.toString())),
                              ),
                              BuildRow(
                                  title: LocaleKeys.AutomaticallyRenewed.tr(),
                                  text: widget.caculation.autoRenew!
                                      ? LocaleKeys.yes.tr()
                                      : LocaleKeys.no.tr()),
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: BuildRow(
                                    title:
                                        LocaleKeys.Use_to_buy_securities.tr(),
                                    text: widget.caculation.addToBuyingPower!
                                        ? LocaleKeys.yes.tr()
                                        : LocaleKeys.no.tr()),
                              ),
                            ]),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 18),
                        child: Text(
                          LocaleKeys.VerificationCode.tr(),
                          style: GlobalStyles2.normalStyle.copyWith(
                            color: ColorConstants().blue1MBKE,
                            fontSize: textSize - 1,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                      //verification
                      Column(
                        children: [
                          Container(
                            margin: EdgeInsets.only(
                                top: 20, bottom: 30, left: 30, right: 30),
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
                                controller: otpController,
                                pinTheme: PinTheme(
                                  shape: PinCodeFieldShape.underline,
                                  borderRadius: BorderRadius.circular(5),
                                  fieldHeight: 45,
                                  fieldWidth: 35,
                                  inactiveFillColor: Theme.of(context)
                                      .dialogBackgroundColor
                                      .withOpacity(0.5),
                                  inactiveColor: Colors.white,
                                  selectedColor: ColorConstants().blue1MBKE,
                                  selectedFillColor: Theme.of(context)
                                      .dialogBackgroundColor
                                      .withOpacity(0.5),
                                  activeFillColor: Theme.of(context)
                                      .dialogBackgroundColor
                                      .withOpacity(0.5),
                                  activeColor: Colors.white,
                                ),
                                cursorColor: Theme.of(context)
                                    .dialogBackgroundColor
                                    .withOpacity(0.5),

                                animationDuration: Duration(milliseconds: 300),
                                textStyle: GlobalStyles2.normalStyle.copyWith(
                                    fontSize: 25,
                                    color: Theme.of(context).primaryColorDark),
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
                                    print("your code: $_code");
                                  });
                                  if (_code.length == 6) {
                                    checkInput(context);
                                  }
                                },

                                onChanged: (value) {
                                  setState(() {
                                    _code = "";
                                    _code = value;
                                  });
                                  if (!_onEditing) {
                                    FocusScope.of(context).unfocus();
                                  }
                                  ;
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
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: CustomButton(
                                      fontSize: textSize - 1,
                                      color: Theme.of(context).shadowColor,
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
                                              color: ColorConstants().blue1MBKE,
                                            ),
                                          ),
                                        )
                                      : CustomButton(
                                          fontSize: textSize - 1,
                                          color: _code.length == 6
                                              ? ColorConstants().blue1MBKE
                                              : ColorConstants()
                                                  .blue1MBKE
                                                  .withOpacity(0.4),
                                          enable:
                                              _code.length == 6 ? true : false,
                                          title: LocaleKeys.Verify.tr(),
                                          function: () {
                                            checkInput(context);
                                          },
                                        ),
                                ),
                              ],
                            ),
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
      ],
    );
  }

  void checkInput(BuildContext context) {
    if (_code.length == 6) {
      setState(() {
        isLoad = true;
      });
      iDepositBloc = IDepositBloc()
        ..add(ConfirmIDepositTran(
            transactionId: widget.transactionId, confirmCode: _code));
      Timer.periodic(Duration(seconds: 3), (timer) {
        if (iDepositBloc.state is IDepositInitial) {
        } else {
          if (iDepositBloc.state is IDepositConfirm) {
            timer.cancel();

            var state = iDepositBloc.state as IDepositConfirm;
            if (state.success == "True") {
              setState(() {
                isLoad = false;
                sendMoney = "";
              });
              Navigator.pop(context, 1);
              showSuccessCard(context);
            } else {
              setState(() {
                isLoad = false;
              });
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
    }
  }

  Future<dynamic> showSuccessCard(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return SuccessCard(
            height: 470,
            title: LocaleKeys.Send_money_successfully.tr(),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 12),
              padding: EdgeInsets.all(10),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    BuildRow(title: LocaleKeys.Sender_name.tr(), text: name),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: BuildRow(
                          title: LocaleKeys.Balance.tr(),
                          text: processNumber(widget.money)),
                    ),
                    BuildRow(
                        title: LocaleKeys.Profit.tr(),
                        text:
                            "${widget.caculation.rate}%/${LocaleKeys.year.tr()}"),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: BuildRow(
                          title: LocaleKeys.Tenor.tr(),
                          text:
                              "${widget.caculation.termDate} ${LocaleKeys.days.tr()}"),
                    ),
                    BuildRow(
                        title: LocaleKeys.Principal_and_profit_after_tax.tr(),
                        text: processNumber(
                            widget.caculation.totalNetValue.toString())),
                    Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: BuildRow(
                          title: LocaleKeys.DateDue.tr(),
                          text:
                              convertDate(widget.caculation.toDate.toString())),
                    ),
                  ]),
            ),
          );
        });
  }
}
