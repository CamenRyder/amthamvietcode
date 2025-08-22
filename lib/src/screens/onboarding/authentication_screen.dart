import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/dialog/dialog_cicurl.dart';
import 'package:msvn/src/widgets/dialog_time.dart';

class AuthenticationScreen extends StatefulWidget {
  @override
  _AuthenticationScreenState createState() => _AuthenticationScreenState();
}

class _AuthenticationScreenState extends State<AuthenticationScreen> {
  bool showLoginForm = true;
  bool forgotDone = false;
  final PageController pagecontroller = PageController();
  int indexPage = 0;
  // ignore: close_sinks
  late AuthenticationBloc authenticationBloc;
  String userID = "";
  String password = "";
  bool savePassword = false;
  TextEditingController _passwordController = new TextEditingController();
  TextEditingController _customerIDController = new TextEditingController();
  @override
  Widget build(BuildContext context) {
    return buildForm(context);
  }

  @override
  void initState() {
    authenticationBloc = AuthenticationBlocController().authenticationBloc;
    authenticationBloc.add(AuthenticationLoadInitial());
    super.initState();
  }

  Widget buildForm(BuildContext context) {
    // ignore: no_leading_underscores_for_local_identifiers

    return Scaffold(
      body: WillPopScope(
        onWillPop: () async => false,
        child: BlocListener<AuthenticationBloc, AuthenticationState>(
          bloc: authenticationBloc,
          listener: (context, state) {
            print("AuthenticationInitial state: " + state.toString());
            if (state is AuthenticationInitial) {}
            if (state is AuthenticationError) {
              Navigator.pop(context);
              if (state.retcode == null) {
                showErrorAlertBVSC(context, state.message!, null, () {});
              } else {
                showErrorAlertBVSC(
                    context,
                    getCodeECS(
                      int.parse(state.retcode!),
                    ),
                    state.retcode,
                    () {});
                // }
                //   setState(() {
                //     isError = true;
                //   });
                // } else {
                //   setState(() {
                //     isError = false;
                //   });
              }
              authenticationBloc.emit(AuthenticationInitial());
              // showDialog<void>(
              //   barrierDismissible: false,
              //   context: context, useSafeArea: false,
              //   // barrierDismissible: false, // user must tap button!
              //   builder: (BuildContext context) {
              //     return LoadDialog(
              //       Error: true,
              //     );
              //   },
              // );
            }
            if (state is AuthenticationLoginDone) {
              Navigator.pop(context);
              // getsub_account();
              // if (state.message != null) {
              //   ShowToarCustom()
              //       .showError("Error: " + getCodeECS(int.parse(state.message!)));
              // }
              selectAccout = "";//Todo: handle default account selection later
              Navigator.pushNamedAndRemoveUntil(
                  context, '/home', arguments: [0, 0], (route) => false);
              // ShowToarCustom().showDone(LocaleKeys.logged_in_successfully.tr());
            } else if (state is AuthenticationLoading) {
              dialogCircular(context);
            } else if (state is AuthenticationLoadInitialDone) {
              print("state.userID: " + state.userID);
              print("state.password: " + state.password);
              setState(() {
                userID = state.userID;
                _customerIDController.text = state.userID;
                password = state.password;
                _passwordController.text = state.password;
                if (state.userID != "" && state.password != "") {
                  savePassword = true;
                }
              });
              print("AuthenticationState: " + state.toString());
              print("_customerIDController: " + userID);
              print("_passwordController: " + password);
              authenticationBloc.emit(AuthenticationInitial());
            }
            if (state is AuthenticationLogoutDone) {
              // Navigator.pop(context);
            }
            // else

            // if (state is ForgotPasswordDone) {
            //   Navigator.pop(context);
            //   dialogNotification(
            //       context,
            //       LocaleKeys.notification.tr(),
            //       Text(
            //         LocaleKeys.send_forgot_password_done.tr(),
            //         overflow: TextOverflow.clip,
            //         textAlign: TextAlign.center,
            //         style: GlobalStyles.normalStyle.copyWith(
            //           color: ColorConstants().grey6MBKE,
            //           fontWeight: FontWeight.w400,
            //           fontSize: 14,
            //         ),
            //       ),
            //       null,
            //       false);
            //   pagecontroller.animateToPage(
            //     0,
            //     duration: const Duration(milliseconds: 400),
            //     curve: Curves.easeInOut,
            //   );
            //   authenticationBloc.emit(AuthenticationInitial());
            // } else {
            //   showDialog<void>(
            //     barrierDismissible: false,
            //     context: context, useSafeArea: false,
            //     // barrierDismissible: false, // user must tap button!
            //     builder: (BuildContext context) {
            //       return LoadDialog(
            //         Error: false,
            //       );
            //     },
            //   );
            // }
          },
          child: LoginScreen(
            // forgotDone: forgotDone,
            authenticationBloc: authenticationBloc,
            pagecontroller: pagecontroller,
            indexPage: indexPage, savePassword: savePassword,
            // state: state,
            customerIDController: _customerIDController,
            passwordController: _passwordController,
          ),
        ),
      ),
    );
  }
}
