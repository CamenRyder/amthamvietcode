import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/change_password/change_password_screen.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/dialog/dialog_cicurl.dart';
import 'package:msvn/src/widgets/dialog/dialog_custom_fomt.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_close.dart';
import 'package:shared/modules/authentication/models/current_user_data.dart';

class ChangePasswordProvider extends StatefulWidget {
  const ChangePasswordProvider({super.key});

  @override
  State<ChangePasswordProvider> createState() => _ChangePasswordProviderState();
}

class _ChangePasswordProviderState extends State<ChangePasswordProvider> {
  late AuthenticationBloc authenticationBloc;

  TextEditingController oldPasswordController = new TextEditingController();
  TextEditingController newPasswordController = new TextEditingController();
  TextEditingController verityPasswordController = new TextEditingController();
  CurrentUserData? currentUserData;
  @override
  void initState() {
    // TODO: implement initState
    authenticationBloc = AuthenticationBlocController().authenticationBloc;
    authenticationBloc.add(AuthenticationGetUser());
    super.initState();
  }

  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
        bloc: authenticationBloc,
        listener: (context, state) {
          print("change_password_provider: " + state.toString());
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
          //             LocaleKeys.ECS30.tr(),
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
          if (state is AuthenticationGetUserDone) {
            setState(() {
              currentUserData = state.currentUserData;
            });
          }
          if (state is AuthenticationChangePasswordDone) {
            oldPasswordController.clear();
            newPasswordController.clear();
            verityPasswordController.clear();
            dialogNotification(
                context,
                LocaleKeys.notification.tr(),
                Container(
                  padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                  height: 40,
                  child: Center(
                      child: Text(
                    LocaleKeys.password_is_changed_done.tr(),
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.center,
                    style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants().grey6MBKE,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  )),
                ), () {
              authenticationBloc.add(AuthenticationLogOut());
              Navigator.pushNamedAndRemoveUntil(
                  context, '/auth', (route) => false);
            }, false);
            // dialogCustomFomt(
            //     context,
            //     200,
            //     LocaleKeys.notification.tr(),
            //     Container(
            //       padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            //       height: 50,
            //       child: Center(
            //         child: Text(
            //           "Đổi mật khẩu thành công",
            //           textAlign: TextAlign.center,
            //           style: GlobalStyles.boldStyle.copyWith(
            //               color: ColorConstants().white1MBKE, fontSize: 12),
            //         ),
            //       ),
            //     ), () {
            //   Navigator.pop(context);
            //   Navigator.pop(context);
            // });
            authenticationBloc.emit(AuthenticationInitial());
          }
          if (state is AuthenticationLoading) {
            dialogCircular(context);
            // Timer(const Duration(milliseconds: 5000), () {
            //   Navigator.pop(context);
            // });
          }
          if (state is AuthenticationError) {
            if (state.retcode == null) {
              showErrorDialog(context, getCodeECS(int.parse(state.message!)),
                  () {
                Navigator.pop(context);
                Navigator.pop(context);
              });
            } else {
              showErrorDialog(context, getCodeECS(int.parse(state.retcode!)),
                  () {
                Navigator.pop(context);
                Navigator.pop(context);
              });
            }
          }
        },
        child: ChangePasswordScreen(
          currentUserData: currentUserData,
          authenticationBloc: authenticationBloc,
          oldPasswordController: oldPasswordController,
          newPasswordController: newPasswordController,
          verityPasswordController: verityPasswordController,
        ));
  }
}
