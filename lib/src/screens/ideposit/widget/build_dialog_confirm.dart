import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_verification_code/flutter_verification_code.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/screens/ideposit/widget/success_icon.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/widgets/error_alert.dart';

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
    return Dialog(
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).dialogBackgroundColor,
          borderRadius: BorderRadius.circular(14),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        height: 270,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(vertical: 1),
              child: Text(
                LocaleKeys.Sign_up_for_iDeposit.tr(),
                style: GlobalStyles2.boldStyle.copyWith(
                  color: Theme.of(context).primaryColorDark,
                  fontSize: 25,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                LocaleKeys.VerificationCode.tr(),
                style: GlobalStyles2.normalStyle.copyWith(
                  color: ColorConstants().blue1MBKE,
                  fontSize: 15,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            Center(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      VerificationCode(
                        textStyle: GlobalStyles2.normalStyle.copyWith(
                          fontSize: 25.0,
                          color: Theme.of(context).primaryColorDark,
                        ),
                        keyboardType: TextInputType.number,
                        length: 6,
                        itemSize: 36,
                        cursorColor: Colors.blue,
                        onCompleted: (String value) {
                          setState(() {
                            widget.code = "${widget.code}$value";
                          });
                          print(".....................code: ${widget.code}");
                        },
                        onEditing: (bool value) {
                          setState(() {
                            widget.code = "";
                            _onEditing = value;
                          });
                          if (!_onEditing) {
                            FocusScope.of(context).unfocus();
                          }
                          ;
                        },
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: GetSize().getWidth(context) * 0.3,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Theme.of(context).shadowColor,
                    ),
                    child: MaterialButton(
                      height: 35,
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
                  Container(
                    width: GetSize().getWidth(context) * 0.3,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: widget.code.length == 6
                          ? ColorConstants().blue1MBKE
                          : ColorConstants().blue1MBKE.withOpacity(0.5),
                    ),
                    child: MaterialButton(
                      height: 35,
                      onPressed: () {
                        if (widget.code.length == 6) {
                          confirmBloc = IDepositBloc()
                            ..add(ConfirmIDepositTran(
                                transactionId: widget.transactionId,
                                confirmCode: widget.code));
                          Timer(Duration(seconds: 1), () {
                            if (confirmBloc.state is IDepositConfirm) {
                              var state = confirmBloc.state as IDepositConfirm;
                              if (state.success == "False") {
                                showDialog(
                                    context: context,
                                    builder: (context) =>
                                        ErrorAlert(title: state.errorMessage));
                              } else {
                                showSuccessCard(context);
                              }
                            } else {
                              setState(() {
                                isLoad = false;
                              });
                              var state = confirmBloc.state as IDepositError;

                              if (state.retCode != "0" && state.retCode != "") {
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
                                    builder: (context) => ErrorAlert(
                                        title: LocaleKeys.ECS614.tr()),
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
                          });
                        }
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
            )
          ],
        ),
      ),
    );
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
                              color: ColorConstants().blue1MBKE,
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
