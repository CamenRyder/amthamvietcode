import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/change_authentication_type/change_authentication_type.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/dialog/dialog_cicurl.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_close.dart';
import 'package:shared/modules/user_information/bloc/user_information/user_information_bloc_public.dart';
import 'package:shared/modules/user_information/models/user_information_model.dart';

import '../../config/code_error/res_code.dart';

class ChangeAuthenticationTypeProvider extends StatefulWidget {
  const ChangeAuthenticationTypeProvider({super.key});

  @override
  State<ChangeAuthenticationTypeProvider> createState() =>
      _ChangeAuthenticationTypeProviderState();
}

class _ChangeAuthenticationTypeProviderState
    extends State<ChangeAuthenticationTypeProvider> {
  bool changeDone = false;
  late UserInformationBloc userInformationBloc;

  UserInformationItem? userInformationItem = null;
  @override
  void initState() {
    userInformationBloc = UserInformationController().userInformationBloc;
    userInformationBloc.add(GetUserInformation(isBVSC: false));
    super.initState();
  }

  String authenTransactionId = "";
  @override
  Widget build(BuildContext context) {
    return BlocListener<UserInformationBloc, UserInformationState>(
        bloc: userInformationBloc,
        listener: (BuildContext context, UserInformationState state) {
          print("UserInformationState: " + state.toString());
          // if (state is ExpiredSessionID) {
          //   authenticationBloc.add(UserLogOut());
          //   dialogCustomFomt(
          //       context,
          //       200,
          //       LocaleKeys.notification.tr(),
          //       Container(
          //         padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
          //         height: 50,
          //         child: Center(
          //           child: Text(
          //             LocaleKeys.ECS030.tr(),
          //             textAlign: TextAlign.center,
          //             style: GlobalStyles.boldStyle.copyWith(
          //                 color: ColorConstants().white1MBKE, fontSize: 12),
          //           ),
          //         ),
          //       ), () {
          //     Navigator.pushNamedAndRemoveUntil(
          //         context, '/auth', (route) => false);
          //   });
          // }
          if (state is UserInformationGetDone) {
            Navigator.pop(context);
            setState(() {
              userInformationItem = state.resolutiones.result!;
            });
            userInformationBloc.emit(UserInformationInitial());
            // currentUserData.inforUser[0].au
          }
          if (state is UserInformationError) {
            setState(() {
              changeDone = false;
            });
            Navigator.pop(context);
            if (state.retcode == null) {
              showErrorDialog(context, state.message!, () {
                userInformationBloc.emit(UserInformationInitial());
                Navigator.pop(context);
              });
            } else {
              showErrorDialog(context, getCodeECS(int.parse(state.retcode!)),
                  () {
                userInformationBloc.emit(UserInformationInitial());
                Navigator.pop(context);
              });
            }
          }
          if (state is UserInformationLoading) {
            dialogCircular(context);
            // Timer(const Duration(milliseconds: 5000), () {
            //   Navigator.pop(context);
            // });
          }
          if (state is UserInformationForgotDone) {
            Navigator.pop(context);
            dialogNotification(
                context,
                LocaleKeys.notification.tr(),
                Container(
                  padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                  height: 40,
                  child: Center(
                      child: Text(
                    LocaleKeys.forgot_pin_done.tr(),
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.center,
                    style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants().grey6MBKE,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  )),
                ),
                null,
                false);
            // userInformationBloc.emit(UserInformationInitial());
            userInformationBloc.add(GetUserInformation(isBVSC: false));
            // currentUserData.inforUser[0].au
          }
          if (state is UserInformationChangePinDone) {
            Navigator.pop(context);
            dialogNotification(
                context,
                LocaleKeys.notification.tr(),
                Container(
                  padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                  height: 100,
                  child: Center(
                    child: Text(
                      LocaleKeys.forgot_pin_done.tr(),
                      overflow: TextOverflow.clip,
                      textAlign: TextAlign.center,
                      style: GlobalStyles.normalStyle.copyWith(
                        color: ColorConstants().grey6MBKE,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                null,
                false);
            setState(() {
              changeDone = true;
            });
            userInformationBloc.emit(UserInformationInitial());
          }

          if (state is UserInformationChangeAuthenticateDone) {
            Navigator.pop(context);
            switch (state.type) {
              case 0:
                dialogNotification(
                    context,
                    LocaleKeys.notification.tr(),
                    Container(
                      padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                      height: 40,
                      child: Center(
                          child: Text(
                        LocaleKeys.pin_code_is_changed_done.tr() +
                            LocaleKeys.static_PIN.tr() +
                            ". " +
                            LocaleKeys.please_login_again_to_use.tr(),
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.center,
                        style: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().grey6MBKE,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      )),
                    ), () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/auth', (route) => false);
                }, false);

                break;
              case 3:
                dialogNotification(
                    context,
                    LocaleKeys.notification.tr(),
                    Container(
                      padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                      height: 40,
                      child: Center(
                          child: Text(
                        LocaleKeys.pin_code_is_changed_done.tr() +
                            LocaleKeys.dynamic_PIN.tr() +
                            ". " +
                            LocaleKeys.please_login_again_to_use.tr(),
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.center,
                        style: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().grey6MBKE,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      )),
                    ), () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/auth', (route) => false);
                }, false);

                break;
              case 4:
                dialogNotification(
                    context,
                    LocaleKeys.notification.tr(),
                    Container(
                      padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                      height: 40,
                      child: Center(
                          child: Text(
                        LocaleKeys.pin_code_is_changed_done.tr() +
                            "OTP. " +
                            LocaleKeys.please_login_again_to_use.tr(),
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.center,
                        style: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().grey6MBKE,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      )),
                    ), () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/auth', (route) => false);
                }, false);

                break;
              default:
                dialogNotification(
                    context,
                    LocaleKeys.notification.tr(),
                    Container(
                      padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                      height: 40,
                      child: Center(
                          child: Text(
                        LocaleKeys.authentication_type_changed_successfully
                            .tr(),
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.center,
                        style: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().grey6MBKE,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      )),
                    ), () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/auth', (route) => false);
                }, false);
            }
            // userInformationBloc.emit(UserInformationInitial());
            setState(() {
              authenTransactionId = "";
            });
            userInformationBloc.add(GetUserInformation(isBVSC: false));
          }
          if (state is UserInformationGetValidateAuthenDone) {
            setState(() {
              authenTransactionId = state.authenTransactionID;
            });
            Navigator.pop(context);
            // dialogNotification(
            //     context,
            //     LocaleKeys.notification.tr(),
            //     Container(
            //       padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
            //       height: 40,
            //       child: Center(
            //           child: Text(
            //         "Đã chuyển thành công. Please check your email!",
            //         overflow: TextOverflow.clip,
            //         textAlign: TextAlign.center,
            //         style: GlobalStyles.normalStyle.copyWith(
            //           color: ColorConstants().grey6MBKE,
            //           fontWeight: FontWeight.w400,
            //           fontSize: 14,
            //         ),
            //       )),
            //     ),
            //     () {});
            // // userInformationBloc.emit(UserInformationInitial());
            userInformationBloc.add(GetUserInformation(isBVSC: false));
          }
        },
        child: userInformationItem == null
            ? SizedBox()
            : ChangeAuthenticationTypeScreen(
                changeDone: changeDone,
                authenTransactionId: authenTransactionId,
                userInformationItem: userInformationItem!,
                userInformationBloc: userInformationBloc,
              ));
  }
}
