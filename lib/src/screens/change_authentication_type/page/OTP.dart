import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/authentication_type.dart';
import 'package:msvn/src/screens/change_authentication_type/widget/text_field_custom.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:shared/modules/user_information/bloc/user_information/user_information_bloc_public.dart';

class OTPPage extends StatefulWidget {
  String authenTransactionId;
  int index;
  bool changeDone;
  UserInformationBloc userInformationBloc;
  AuthenticationType authenticationType;
  OTPPage(
      {super.key,
      required this.authenTransactionId,
      required this.index,
      required this.changeDone,
      required this.authenticationType,
      required this.userInformationBloc});

  @override
  State<OTPPage> createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  TextEditingController textEditingController = new TextEditingController();
  String tokenCode = "";

  @override
  Widget build(BuildContext context) {
    if (widget.changeDone == true) {
      setState(() {
        tokenCode = "";
      });
      textEditingController.clear();
    }
    return Form(
      key: _key,
      child: Column(
        children: [
          if (widget.authenticationType == AuthenticationType.OTP) ...[
            InkWell(
              borderRadius: BorderRadius.circular(5),
              onTap: () {
                setState(() {
                  widget.index = -1;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: ColorConstants().buttonColor,
                ),
                width: double.infinity,
                height: 40,
                child: Center(
                  child: Text(
                    LocaleKeys.manage_OTP_receiver_devices.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 15,
                        color: ColorConstants().yellow2MBKE,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ] else ...[
            Text(
              LocaleKeys.confirm_to_change_the_selected_authentication_type
                  .tr(),
              style: GlobalStyles.normalStyle
                  .copyWith(color: ColorConstants().grey6MBKE, fontSize: 14),
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.authenticationType == AuthenticationType.STATIC_PIN
                        ? LocaleKeys.confirmation_code.tr() +
                            " (" +
                            LocaleKeys.static_PIN.tr() +
                            ")"
                        : widget.authenticationType ==
                                AuthenticationType.DYNAMIC_PIN
                            ? LocaleKeys.confirmation_code.tr() +
                                " (" +
                                LocaleKeys.dynamic_PIN.tr() +
                                ")"
                            : "",
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                          child: TextFiledCustom(
                              textController: textEditingController,
                              onChanged: (value) {
                                setState(() {
                                  tokenCode = value;
                                });
                              },
                              text: widget.authenticationType ==
                                      AuthenticationType.DYNAMIC_PIN
                                  ? LocaleKeys.dynamic_PIN.tr()
                                  : LocaleKeys.static_PIN.tr())),
                      if (widget.authenticationType ==
                          AuthenticationType.DYNAMIC_PIN) ...[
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
                ),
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
            SizedBox(
              height: 15,
            ),
            if (widget.authenTransactionId != "") ...[
              Text(
                widget.authenticationType == AuthenticationType.DYNAMIC_PIN
                    ? LocaleKeys.authentication_code_dynamic.tr()
                    : widget.authenticationType == AuthenticationType.OTP
                        ? LocaleKeys.authentication_code_OTP.tr()
                        : "",
                style: GlobalStyles.normalStyle
                    .copyWith(color: ColorConstants().red1MBKE, fontSize: 14),
              ),
            ],
            SizedBox(
              height: 15,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 0, right: 0),
                      child: InkWell(
                        onTap: () {
                          if (tokenCode == "") {
                            switch (widget.authenticationType) {
                              case AuthenticationType.DYNAMIC_PIN:
                                showErrorDialog(context, LocaleKeys.ECI422.tr(),
                                    () {
                                  Navigator.pop(context);
                                });
                                break;
                              case AuthenticationType.STATIC_PIN:
                                showErrorDialog(context, LocaleKeys.ECI422.tr(),
                                    () {
                                  Navigator.pop(context);
                                });
                                break;
                              default:
                                showErrorDialog(context, LocaleKeys.ECI422.tr(),
                                    () {
                                  Navigator.pop(context);
                                });
                                break;
                            }
                          } else {
                            widget.userInformationBloc.add(
                                UserInformationChangeAuthenticate(
                                    authenTransactionId:
                                        widget.authenTransactionId,
                                    type: 4,
                                    tokenCode: tokenCode));
                            setState(() {
                              tokenCode = "";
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
                            color: ColorConstants().yellow2MBKE.withOpacity(1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      )),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 0, right: 0),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            tokenCode = "";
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
                                      color: ColorConstants().black1MBKE))),
                          decoration: BoxDecoration(
                            color: ColorConstants().grey7MBKE.withOpacity(1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      )),
                ),
              ],
            ),
          ]
        ],
      ),
    );
  }
}
