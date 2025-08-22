import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/authentication_type.dart';
import 'package:msvn/src/screens/change_authentication_type/widget/text_field_custom.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:shared/modules/user_information/bloc/user_information/user_information_bloc_public.dart';

class DynamicPinPage extends StatefulWidget {
  UserInformationBloc userInformationBloc;
  int index;
  bool changeDone;
  String authenTransactionId;
  AuthenticationType authenticationType;
  DynamicPinPage(
      {super.key,
      required this.index,
      required this.changeDone,
      required this.authenTransactionId,
      required this.authenticationType,
      required this.userInformationBloc});

  @override
  State<DynamicPinPage> createState() => _DynamicPinPageState();
}

class _DynamicPinPageState extends State<DynamicPinPage> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  TextEditingController textEditingController = new TextEditingController();
  String PIN = "";
  @override
  Widget build(BuildContext context) {
    if (widget.changeDone == true) {
      setState(() {
        PIN = "";
      });
      textEditingController.clear();
    }
    return Form(
      key: _key,
      child: Column(
        children: [
          if (widget.authenticationType != AuthenticationType.DYNAMIC_PIN) ...[
            Text(
              LocaleKeys.confirm_to_change_the_selected_authentication_type
                  .tr(),
              style: GlobalStyles.normalStyle
                  .copyWith(color: ColorConstants().grey6MBKE, fontSize: 14),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.authenticationType == AuthenticationType.STATIC_PIN
                        ? LocaleKeys.confirmation_code.tr() + " (" + "PIN" + ")"
                        : widget.authenticationType == AuthenticationType.OTP
                            ? LocaleKeys.confirmation_code.tr() + " (OTP)"
                            : "",
                    overflow: TextOverflow.clip,
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ),
                Expanded(
                    child: TextFiledCustom(
                  obscureText:
                      widget.authenticationType == AuthenticationType.STATIC_PIN
                          ? true
                          : false,
                  onChanged: (value) {
                    print(value);
                    setState(() {
                      PIN = value;
                    });

                    ;
                    print(PIN);
                  },
                  text:
                      widget.authenticationType == AuthenticationType.STATIC_PIN
                          ? LocaleKeys.static_PIN.tr()
                          : "OTP",
                  textController: textEditingController,
                )),
                if (widget.authenticationType == AuthenticationType.OTP) ...[
                  InkWell(
                    onTap: () {
                      widget.userInformationBloc
                          .add(UserInformationGetValidateAuthen(
                        accountNo: subAccoutList[0].accountNo!,
                      ));
                    },
                    child: Icon(
                      Icons.refresh,
                      size: 30,
                      color: ColorConstants().grey6MBKE,
                    ),
                  )
                ]
              ],
            ),
            if (widget.authenTransactionId != "") ...[
              SizedBox(
                width: double.infinity,
                child: Text(
                  "Mã GD:" + widget.authenTransactionId,
                  textAlign: TextAlign.end,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants().white1MBKE, fontSize: 14),
                ),
              ),
            ],
            if (widget.authenTransactionId != "") ...[
              SizedBox(
                height: 15,
              ),
              Text(
                widget.authenticationType == AuthenticationType.DYNAMIC_PIN
                    ? LocaleKeys.authentication_code_dynamic.tr()
                    : widget.authenticationType == AuthenticationType.OTP
                        ? LocaleKeys.authentication_code_OTP.tr()
                        : "",
                style: GlobalStyles.normalStyle
                    .copyWith(color: ColorConstants().red1MBKE, fontSize: 14),
              ),
              SizedBox(
                height: 15,
              ),
            ],
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                        padding: const EdgeInsets.only(left: 0, right: 0),
                        child: InkWell(
                          onTap: () {
                            if (PIN == "") {
                              showErrorDialog(context, LocaleKeys.ECI422.tr(),
                                  () {
                                Navigator.pop(context);
                              });
                            } else {
                              widget.userInformationBloc.add(
                                  UserInformationChangeAuthenticate(
                                      type: 3,
                                      tokenCode: PIN,
                                      authenTransactionId:
                                          widget.authenTransactionId));
                              setState(() {
                                PIN = "";
                              });
                              textEditingController.clear();
                            }

                            // ontap!(textEditingController.text);
                          },
                          child: Container(
                            // width: double.infinity,
                            height: 40,
                            child: Center(
                                child: Text(LocaleKeys.agree.tr(),
                                    style: GlobalStyles.boldStyle.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: ColorConstants().black1MBKE))),
                            decoration: BoxDecoration(
                              color:
                                  ColorConstants().yellow2MBKE.withOpacity(1),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        )),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Padding(
                            padding: const EdgeInsets.only(left: 0, right: 0),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  PIN = "";
                                });
                                textEditingController.clear();
                              },
                              child: Container(
                                // width: double.infinity,
                                height: 40,
                                child: Center(
                                    child: Text(LocaleKeys.reset.tr(),
                                        style: GlobalStyles.boldStyle.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color:
                                                ColorConstants().black1MBKE))),
                                decoration: BoxDecoration(
                                  color:
                                      ColorConstants().grey7MBKE.withOpacity(1),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                            )),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ],
      ),
    );
  }
}
