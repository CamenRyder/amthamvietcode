import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/screens/ideposit/widget/success_icon.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class SuccessCard extends StatefulWidget {
  SuccessCard({
    Key? key,
    this.tapController,
    required this.child,
    required this.title,
    required this.height,
    this.success = true,
    this.nameCard = "",
  }) : super(key: key);
  TabController? tapController;
  final Widget child;
  final String title;
  final double height;
  String nameCard;
  bool success;
  @override
  State<SuccessCard> createState() => _SuccessCardState();
}

class _SuccessCardState extends State<SuccessCard> {
  bool save = true;
  bool isLoad = false;
  bool _onEditing = true;
  late IDepositBloc iDepositBloc;

  late IDepositBloc infomationBloc;
  String transactionId = "";
  String _code = "";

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
            top: 55,
            left: 20,
            right: 20,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 18,
                ),
                child: SingleChildScrollView(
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
                            widget.nameCard.isEmpty
                                ? LocaleKeys.iDepositTransaction.tr()
                                : widget.nameCard,
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: textSize,
                                color: Theme.of(context).primaryColorDark,
                                fontWeight: FontWeight.w500),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: Text(
                              widget.title,
                              style: GlobalStyles2.boldStyle.copyWith(
                                fontSize: titleSize,
                                color: Theme.of(context).primaryColorDark,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Container(child: widget.child),
                        ],
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Column(
                        children: [
                          widget.success
                              ? Row(
                                  children: [
                                    Expanded(
                                      child: CustomButton(
                                        fontSize: textSize - 1,
                                        width: double.infinity,
                                        color: ColorConstants().blue1MBKE,
                                        title: LocaleKeys.Done.tr(),
                                        function: () {
                                          Navigator.pop(context);
                                        },
                                      ),
                                    ),
                                  ],
                                )
                              : Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: CustomButton(
                                        fontSize: textSize - 1,
                                        title: LocaleKeys.Cancel.tr(),
                                        function: () {
                                          Navigator.pop(context);
                                        },
                                        color: Theme.of(context).shadowColor,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15,
                                    ),
                                    Expanded(
                                        flex: 1,
                                        child: isLoad
                                            ? Container(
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
                                                title: LocaleKeys.Register.tr(),
                                                function: () {
                                                  registerIDeposit(context);
                                                },
                                                color:
                                                    ColorConstants().blue1MBKE,
                                              )),
                                  ],
                                ),
                        ],
                      ),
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

  void registerIDeposit(BuildContext context) {
    setState(() {
      isLoad = true;
    });
    iDepositBloc = IDepositBloc()..add(RegisterIDeposit());
    Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (iDepositBloc.state is IDepositInitial) {
      } else {
        if (iDepositBloc.state is IDepositSubmit) {
          var state = iDepositBloc.state as IDepositSubmit;
          setState(() {
            isLoad = false;
          });
          Navigator.pop(context, 1);
          setState(() {
            transactionId = state.transactionId;
          });
          showDialog(
              barrierDismissible: false,
              context: context,
              builder: (context) {
                return BuildDialogConfirm(
                  code: _code,
                  transactionId: transactionId,
                );
              }).then((value) => setState(() {
                widget.tapController!.index = 0;
              }));
          timer.cancel();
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
                builder: (context) => ErrorAlert(title: LocaleKeys.ECS614.tr()),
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

class BuildDialogConfirm extends StatefulWidget {
  BuildDialogConfirm({
    Key? key,
    required this.code,
    required this.transactionId,
  }) : super(key: key);

  String code;
  String transactionId;
  @override
  State<BuildDialogConfirm> createState() => _BuildDialogConfirmState();
}

class _BuildDialogConfirmState extends State<BuildDialogConfirm> {
  bool isLoad = false;
  bool _onEditing = true;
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
            ),
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
            child: Dialog(
              backgroundColor:
                  Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
              insetPadding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                // bottom: 188,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 20,
                    ),
                    // height: 270,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 1),
                            child: Text(
                              LocaleKeys.Sign_up_for_iDeposit.tr(),
                              style: GlobalStyles2.boldStyle.copyWith(
                                color: Theme.of(context).primaryColorDark,
                                fontSize: titleSize + 8,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            child: Text(
                              LocaleKeys.VerificationCode.tr(),
                              style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().blue1MBKE,
                                fontSize: textSize - 1,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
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
                                        widget.code = v;
                                      });
                                      print(
                                          ".....................code: ${widget.code}");
                                      if (!isLoad && widget.code.length == 6) {
                                        submitRegister(context);
                                      }
                                    },

                                    onChanged: (value) {
                                      setState(() {
                                        widget.code = value;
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
                              SizedBox(
                                height: 30,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                flex: 1,
                                child: CustomButton(
                                  fontSize: textSize - 1,
                                  title: LocaleKeys.Cancel.tr(),
                                  function: () {
                                    Navigator.pop(context);
                                  },
                                  color: Theme.of(context).shadowColor,
                                ),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                flex: 1,
                                child: CustomButton(
                                  fontSize: textSize - 1,
                                  title: LocaleKeys.Confirm.tr(),
                                  function: () {
                                    if (!isLoad && widget.code.length == 6) {
                                      submitRegister(context);
                                    }
                                  },
                                  color: isLoad
                                      ? ColorConstants()
                                          .blue1MBKE
                                          .withOpacity(0.5)
                                      : widget.code.length == 6
                                          ? ColorConstants().blue1MBKE
                                          : ColorConstants()
                                              .blue1MBKE
                                              .withOpacity(0.5),
                                ),
                              ),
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

  void submitRegister(BuildContext context) {
    if (widget.code.length == 6) {
      setState(() {
        isLoad = true;
      });
      confirmBloc = IDepositBloc()
        ..add(ConfirmIDepositTran(
            transactionId: widget.transactionId, confirmCode: widget.code));
      Timer.periodic(Duration(seconds: 3), (timer) {
        if (confirmBloc.state is IDepositInitial) {
        } else {
          if (confirmBloc.state is IDepositConfirm) {
            timer.cancel();
            setState(() {
              isLoad = false;
            });
            var state = confirmBloc.state as IDepositConfirm;
            if (state.success == "True") {
              Navigator.pop(context, 1);
              showSuccessCard(context);
            } else {
              showDialog(
                  context: context,
                  builder: (context) => ErrorAlert(
                        title: (state.errorMessage != "" ||
                                state.errorMessage != "null")
                            ? state.errorMessage
                            : LocaleKeys.ECS016.tr(),
                      ));
            }
          } else if (confirmBloc.state is IDepositError) {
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
    }
  }

  Future<dynamic> showSuccessCard(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return Stack(
            children: [
              ClipRRect(
                child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                    )),
              ),
              Dialog(
                backgroundColor:
                    Theme.of(context).dialogBackgroundColor.withOpacity(0.4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 31,
                        vertical: 20,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                SuccessIcon(),
                                Padding(
                                  padding:
                                      const EdgeInsets.only(top: 20, bottom: 8),
                                  child: Text(
                                    LocaleKeys.utilities.tr(),
                                    style: GlobalStyles2.normalStyle.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: textSize,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                  ),
                                ),
                                Text(
                                  LocaleKeys
                                          .Successfully_registered_for_iDeposit
                                      .tr(),
                                  style: GlobalStyles2.boldStyle.copyWith(
                                    fontSize: titleSize,
                                    color: Theme.of(context).primaryColorDark,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 30,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: CustomButton(
                                      fontSize: textSize - 1,
                                      color: ColorConstants().blue1MBKE,
                                      title: LocaleKeys.Deposit_iDeposit.tr(),
                                      function: () {
                                        Navigator.pop(context, 1);
                                      }),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        });
  }
}
