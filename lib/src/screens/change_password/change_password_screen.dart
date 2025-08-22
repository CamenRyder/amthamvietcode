import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/change_password/widget/textFiedCustom.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:shared/modules/authentication/models/current_user_data.dart';

class ChangePasswordScreen extends StatefulWidget {
  CurrentUserData? currentUserData;
  AuthenticationBloc authenticationBloc;

  TextEditingController oldPasswordController;
  TextEditingController newPasswordController;
  TextEditingController verityPasswordController;
  ChangePasswordScreen(
      {super.key,
      this.currentUserData,
      required this.authenticationBloc,
      required this.oldPasswordController,
      required this.newPasswordController,
      required this.verityPasswordController});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        shadowColor: Colors.transparent,
        title: AutoSizeText(
          maxFontSize: 20,
          minFontSize: 18,
          LocaleKeys.changePassword.tr(),
          style: Theme.of(context)
              .textTheme
              .labelMedium!
              .copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _key,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: ListView(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.customerNumber.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                Expanded(
                  child: Text(
                    widget.currentUserData == null
                        ? "-"
                        : widget.currentUserData!.inforUser![0].customerNo ??
                            "",
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.end,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.customerID.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                Expanded(
                  child: Text(
                    widget.currentUserData == null
                        ? "-"
                        : widget.currentUserData!.inforUser![0].customerId ??
                            "",
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.end,
                  ),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.fullName.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                Expanded(
                  child: Text(
                    widget.currentUserData == null
                        ? "-"
                        : widget.currentUserData!.inforUser![0].customerName ??
                            "",
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.end,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.oldPassword.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                SizedBox(
                    width: GetSize().getWidth(context) / 2,
                    child: ChangePasswordTextFiled(
                      text: LocaleKeys.oldPassword.tr(),
                      onChanged: (text) {},
                      textEditingController: widget.oldPasswordController,
                    )),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.newPassword.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                SizedBox(
                    width: GetSize().getWidth(context) / 2,
                    child: ChangePasswordTextFiled(
                      text: LocaleKeys.newPassword.tr(),
                      onChanged: (text) {},
                      textEditingController: widget.newPasswordController,
                    )),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.verifyNewPassword.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                SizedBox(
                    width: GetSize().getWidth(context) / 2,
                    child: ChangePasswordTextFiled(
                      text: LocaleKeys.verifyNewPassword.tr(),
                      onChanged: (text) {},
                      textEditingController: widget.verityPasswordController,
                    )),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 0, right: 0),
                      child: InkWell(
                        onTap: () {
                          if (widget.oldPasswordController.text == "") {
                            showErrorDialog(context, LocaleKeys.ECI035.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (widget.newPasswordController.text == "") {
                            showErrorDialog(context, LocaleKeys.ECI036.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (widget.verityPasswordController.text ==
                              "") {
                            showErrorDialog(context, LocaleKeys.ECI037.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (widget.newPasswordController.text.length <
                                  8 ||
                              widget.newPasswordController.text.length > 50) {
                            showErrorDialog(context, LocaleKeys.ECI233.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (widget.newPasswordController.text ==
                              widget.oldPasswordController.text) {
                            showErrorDialog(context, LocaleKeys.ECS641.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else {
                            widget.authenticationBloc.add(
                              AuthenticationChangePassworld(
                                  oldPassword:
                                      widget.oldPasswordController.text,
                                  newPassword:
                                      widget.newPasswordController.text),
                            );
                            // setState(() {
                            //   oldPassword = "";
                            //   newPassword = "";
                            //   verityPassword = "";
                            // });
                            widget.oldPasswordController.clear();
                            widget.newPasswordController.clear();
                            widget.verityPasswordController.clear();
                          }

                          // ontap!(textEditingController.text);
                        },
                        child: Container(
                          // width: double.infinity,
                          height: 40,
                          child: Center(
                              child: Text(LocaleKeys.Confirm.tr(),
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
                        widget.oldPasswordController.clear();
                        widget.newPasswordController.clear();
                        widget.verityPasswordController.clear();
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
                    ),
                  ),
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}
