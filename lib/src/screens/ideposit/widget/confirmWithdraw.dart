import 'dart:async';
import 'dart:ui';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/ideposit/model/withdraw.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/screens/ideposit/widget/custom_switch.dart';
import 'package:msvn/src/screens/ideposit/widget/success_card.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared/modules/ideposit/bloc/i_deposit_bloc.dart';

class ConfirmWithdraw extends StatefulWidget {
  ConfirmWithdraw({
    this.height = 460,
    required this.withdraw_ideposit,
    required this.money,
    required this.transactionId,
    Key? key,
  }) : super(key: key);
  double height;
  final Withdraw withdraw_ideposit;
  final String money;
  final String transactionId;
  @override
  State<ConfirmWithdraw> createState() => _ConfirmWithdrawState();
}

class _ConfirmWithdrawState extends State<ConfirmWithdraw> {
  bool select = false;
  bool show = true;
  bool _onEditing = true;
  bool isLoad = false;
  String _code = "";
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  TextEditingController controller = TextEditingController();
  late IDepositBloc confirmBloc;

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
            top: 20,
            left: 20,
            right: 20,
            // bottom: 188,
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
                      vertical: 20,
                    ),
                    // height: widget.height,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      LocaleKeys.Amount_withdrawn.tr(),
                                      style: GlobalStyles2.normalStyle.copyWith(
                                        color: ColorConstants().blue1MBKE,
                                        fontSize: textSize,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Text(
                                        "${processNumber(widget.money)}",
                                        style: GlobalStyles2.boldStyle.copyWith(
                                          color: Theme.of(context)
                                              .primaryColorDark,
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
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 12),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: Theme.of(context).shadowColor,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                BuildRow(
                                    title:
                                        LocaleKeys.Early_withdrawal_profit.tr(),
                                    text:
                                        "${roundDouble((widget.withdraw_ideposit.interestRate), 2)}%"),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                      title: LocaleKeys.Number_of_holding_days
                                          .tr(),
                                      text: processNumber(widget
                                          .withdraw_ideposit.termInDays
                                          .toString())),
                                ),
                                BuildRow(
                                    title:
                                        LocaleKeys.Real_interest_received.tr(),
                                    text: processNumber(widget
                                        .withdraw_ideposit.interestValue
                                        .toString())),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                      title: LocaleKeys.Tax.tr(),
                                      text: processNumber(widget
                                          .withdraw_ideposit.totalVat
                                          .toString())),
                                ),
                                BuildRow(
                                    title:
                                        LocaleKeys.Num_of_stock_received.tr(),
                                    text: processNumber(widget
                                        .withdraw_ideposit.totalNetValue
                                        .toString())),
                              ],
                            ),
                          ),

                          //verification
                          Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(
                                    top: 20, left: 25, right: 25),
                                child: Text(
                                  LocaleKeys.VerificationCode.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    color: ColorConstants().blue1MBKE,
                                    fontSize: textSize - 1,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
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

                                    animationDuration:
                                        Duration(milliseconds: 300),
                                    textStyle:
                                        GlobalStyles2.normalStyle.copyWith(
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
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Row(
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
                                              width: double.infinity,
                                              alignment: Alignment.center,
                                              child: SizedBox(
                                                width: 30,
                                                height: 30,
                                                child:
                                                    CircularProgressIndicator(
                                                  color: ColorConstants()
                                                      .blue1MBKE,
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
                                              width: double.infinity,
                                              enable: _code.length == 6
                                                  ? true
                                                  : false,
                                              title: LocaleKeys.Verify.tr(),
                                              function: () {
                                                if (_code.length == 6) {
                                                  checkInput(context, _code);
                                                }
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
          ),
        ),
      ],
    );
  }

  Column inputPin(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.only(right: 10),
                child: Theme(
                  data: Theme.of(context).copyWith(
                      textSelectionTheme:
                          TextSelectionThemeData(selectionColor: Colors.blue)),
                  child: TextFormField(
                    onChanged: (value) => setState(() {}),
                    validator: (value) => value!.isEmpty ? "" : null,
                    controller: controller,
                    obscureText: show,
                    cursorColor: Theme.of(context).primaryColorDark,
                    keyboardType: TextInputType.numberWithOptions(
                        signed: true, decimal: true),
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
                CustomSwitch(
                  select: select,
                  function: () {},
                ),
              ],
            )
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 15),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Theme.of(context).shadowColor,
              ),
              child: MaterialButton(
                height: 40,
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  LocaleKeys.Cancel.tr(),
                  style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: 15,
                    color: Theme.of(context).primaryColorDark,
                  ),
                ),
              ),
            ),
            isLoad
                ? Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.symmetric(vertical: 15),
                    child: SizedBox(
                      width: 30,
                      height: 30,
                      child: CircularProgressIndicator(
                        color: ColorConstants().blue1MBKE,
                      ),
                    ),
                  )
                : Container(
                    margin: EdgeInsets.symmetric(vertical: 15),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: controller.text.toString().isEmpty
                          ? ColorConstants().blue1MBKE.withOpacity(0.5)
                          : ColorConstants().blue1MBKE,
                    ),
                    child: MaterialButton(
                      height: 40,
                      onPressed: () {
                        checkInput(context, controller.text);
                      },
                      child: Text(
                        LocaleKeys.Confirm.tr(),
                        style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: 15,
                          color: ColorConstants().black4MBKE,
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ],
    );
  }

  void checkInput(BuildContext context, String confirmCode) {
    if (_key.currentState?.validate() ?? true) {
      setState(() {
        isLoad = true;
      });
      print("===========data submit=======");
      print(controller.text);
      print(widget.transactionId);
      confirmBloc = IDepositBloc()
        ..add(ConfirmIDepositTran(
            confirmCode: confirmCode, transactionId: widget.transactionId));
      Timer.periodic(Duration(milliseconds: 500), (timer) {
        if (confirmBloc.state is IDepositInitial) {
        } else {
          if (confirmBloc.state is IDepositConfirm) {
            setState(() {
              isLoad = false;
            });
            timer.cancel();
            var state = confirmBloc.state as IDepositConfirm;

            if (state.success == "True") {
              showSuccessCard(context).then(
                (value) => Navigator.pop(context, 1),
              );
            } else {
              if (state.success == "False") {
                showDialog(
                    context: context,
                    builder: (context) => ErrorAlert(
                          title: (state.errorMessage != "" ||
                                  state.errorMessage != "null")
                              ? state.errorMessage
                              : LocaleKeys.ECS016.tr(),
                        ));
              } else {
                showDialog(
                    context: context,
                    builder: (context) => ErrorAlert(
                          title: LocaleKeys.Something_went_wrong.tr(),
                        )).then((value) => Navigator.pop(context));
              }
            }
          } else {
            timer.cancel();
            setState(() {
              isLoad = false;
            });
            var state = confirmBloc.state as IDepositError;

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

  Future<dynamic> showSuccessCard(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => SuccessCard(
        height: 455,
        title: LocaleKeys.Withdrawal_successful.tr(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              BuildRow(
                  fontWeight: FontWeight.w300,
                  title: LocaleKeys.Amount_withdrawn.tr(),
                  text: processNumber(widget.money)),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: BuildRow(
                    fontWeight: FontWeight.w300,
                    title: LocaleKeys.Early_withdrawal_profit.tr(),
                    text:
                        "${roundDouble((widget.withdraw_ideposit.interestRate), 2)}%"),
              ),
              BuildRow(
                  fontWeight: FontWeight.w300,
                  title: LocaleKeys.Number_of_holding_days.tr(),
                  text: processNumber(
                      widget.withdraw_ideposit.termInDays.toString())),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: BuildRow(
                    fontWeight: FontWeight.w300,
                    title: LocaleKeys.Real_interest_received.tr(),
                    text: processNumber(
                        widget.withdraw_ideposit.interestValue.toString())),
              ),
              BuildRow(
                  fontWeight: FontWeight.w300,
                  title: LocaleKeys.Tax.tr(),
                  text: processNumber(
                      widget.withdraw_ideposit.totalVat.toString())),
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: BuildRow(
                    fontWeight: FontWeight.w300,
                    title: LocaleKeys.Num_of_stock_received.tr(),
                    text: processNumber(
                        widget.withdraw_ideposit.totalNetValue.toString())),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
