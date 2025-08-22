import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/onboarding/widget/listSelectLink.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/icon_language.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:shared/modules/biometric/bloc/biometric/biometric_event.dart';
import 'package:shared/modules/biometric/bloc/biometric/biometric_state.dart';
import 'package:shared/modules/biometric/bloc/bloc_controller.dart';
import 'package:shared/modules/trade_log/model/trade_log_model.dart';
import 'package:shared/modules/trade_log/model/trade_log_socket_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared/globals.dart' as globals;
import 'widget/text_filed_custom.dart';

class LoginScreen extends StatefulWidget {
  final AuthenticationBloc authenticationBloc;
  final String? customerID;
  final String? password;
  bool savePassword;
  PageController pagecontroller;
  TextEditingController customerIDController;
  TextEditingController passwordController;
  int indexPage;
  LoginScreen(
      {super.key,
      required this.authenticationBloc,
      this.customerID,
      this.password,
      required this.savePassword,
      required this.indexPage,
      required this.pagecontroller,
      required this.customerIDController,
      required this.passwordController});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LocalAuthentication auth = LocalAuthentication();
  TextEditingController textEditingController = new TextEditingController(
    text: "https://apiapp.yuanta.com.vn/api",
  );
  bool isIOSDevice = false;
  // final GlobalKey<FormState> _key = GlobalKey<FormState>();
  // final _CaptchaController = TextEditingController();
  // var _IDCompanyController = TextEditingController();
  TextEditingController _link = TextEditingController();
  bool isPass = true;
  bool authenticated = false;
  late BiometricBloc biometricBloc;
  int login = 3;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    biometricBloc = BiometricBlocController().biometricBloc;
    isIOSDevice = Platform.isIOS;
    if (widget.customerIDController.text != "" &&
        widget.passwordController.text != "") {
      setState(() {
        widget.savePassword = true;
      });
    }
  }

  num aaaa = 7980009.0;
  double paddingHorizontalScreen = 30;
  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    double heightScreen = MediaQuery.of(context).size.height;
    print("dasnfnkdamnkfpkfa");
    return GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: BlocListener<BiometricBloc, BiometricState>(
          bloc: biometricBloc,
          listener: (context, statebio) async {
            print(statebio);
            if (statebio is BiometricOn) {
              print("ggggg: " + statebio.toString());
              try {
                setState(() {
                  _isAuthenticating = true;
                  _authorized = 'Authenticating';
                });
                authenticated = await auth.authenticate(
                  localizedReason: LocaleKeys.nouti_login_text_1.tr(),
                  options: const AuthenticationOptions(
                    stickyAuth: true,
                    biometricOnly: true,
                  ),
                );
                setState(() {
                  _isAuthenticating = false;
                  _authorized = 'Authenticating';
                });
                if (authenticated == true) {
                  // widget.authenticationBloc.add(BiometricUserLogin());
                  setState(() {
                    _showBio = false;
                  });
                } else {
                  setState(() {
                    login = login - 1;
                  });
                  ShowToarCustom()
                      .showError(LocaleKeys.cancel_login_with_biometrics.tr());
                  setState(() {
                    _showBio = false;
                  });
                }
              } on PlatformException catch (e) {
                setState(() {
                  login = login - 1;
                });
                ShowToarCustom()
                    .showError(LocaleKeys.not_support_biometrics.tr());

                setState(() {
                  _isAuthenticating = false;
                  _authorized = 'Error - ${e.message}';
                });
                return;
              }
              if (!mounted) {
                return;
              }

              final String message =
                  authenticated ? 'Authorized' : 'Not Authorized';
              setState(() {
                _authorized = message;
              });
              biometricBloc.emit(BiometricInitial());
            }
            if (statebio is BiometricOff) {
              ShowToarCustom()
                  .showError(LocaleKeys.unregistered_biometrics.tr());
              biometricBloc.emit(BiometricInitial());
            } else {
              biometricBloc.emit(BiometricInitial());
            }
          },
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                image: Image.asset(
                  'assets/images/png/background_login_new.png',
                ).image,
              ),
            ),
            child: Scaffold(
              backgroundColor: ColorConstants().transparentMBKE,
              resizeToAvoidBottomInset: true,
              appBar: appBarLoginWidget(),
              body: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: paddingHorizontalScreen),
                  child: SingleChildScrollView(
                    child: SizedBox(
                      height: heightScreen - 100,
                      child: Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: () => showDialogPickingAPI(context),
                                child: Image.asset(
                                  "assets/images/png/logoApp1.png",
                                  width: widthScreen / 2.3,
                                  height: heightScreen / 15,
                                ),
                              ),
                              AutoSizeText(
                                LocaleKeys.introduce_product.tr(),
                                maxFontSize: 16,
                                minFontSize: 14,
                                style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: heightScreen / 20,
                          ),
                          Material(
                            color: Colors.transparent,
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                            child: Container(
                              width: heightScreen / 2.3,
                              padding: EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  TextFieldLoginName(),
                                  SizedBox(
                                    height: 12,
                                  ),
                                  TextFiledPassword(),
                                  SizedBox(
                                    height: 12,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      savePassWord(),
                                      AutoSizeText(
                                        LocaleKeys.forgotPassword.tr(),
                                        minFontSize: 8,
                                        maxFontSize: 11,
                                        style: GlobalStyles.boldStyle.copyWith(
                                          // decoration: TextDecoration.underline,
                                          color: ColorConstants().yellow5MBKE,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      LoginButton(),
                                      SizedBox(width: 12),
                                      BiomatricButton()
                                    ],
                                  ),
                                  Container(
                                    margin: EdgeInsets.symmetric(vertical: 12),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            color: ColorConstants.grey1MBKED,
                                            height: 1,
                                          ),
                                        ),
                                        Container(
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 12),
                                          child: AutoSizeText(
                                            LocaleKeys.or.tr(),
                                            minFontSize: 8,
                                            maxFontSize: 11,
                                            style:
                                                GlobalStyles.boldStyle.copyWith(
                                              // decoration: TextDecoration.underline,
                                              color: ColorConstants.grey1MBKED,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            color: ColorConstants.grey1MBKED,
                                            height: 1,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  Container(
                                    width: heightScreen / 2.3,
                                    padding: EdgeInsets.all(9),
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: 9,
                                        ),
                                        Image.asset(
                                          "assets/images/png/logo_google.png",
                                          width: widthScreen / 17,
                                          height: widthScreen / 16,
                                        ),
                                        Expanded(
                                            child: AutoSizeText(
                                          LocaleKeys.login_with_google.tr(),
                                          minFontSize: 12,
                                          maxFontSize: 15,
                                          textAlign: TextAlign.center,
                                          style: GlobalStyles.boldStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .black1MBKE,
                                                  fontWeight:
                                                      FontWeight.normal),
                                        )),
                                      ],
                                    ),
                                    decoration: BoxDecoration(
                                      // color: FlutterFlowTheme.of(context).secondaryBackground,
                                      color: Colors.white,
                                      border: Border.all(
                                        color: ColorConstants().yellow5MBKE,
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(17),
                                    ),
                                  ),
                                  if (isIOSDevice)
                                    Container(
                                      width: heightScreen / 2.3,
                                      margin: EdgeInsets.only(top: 12),
                                      padding: EdgeInsets.all(9),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: 9,
                                          ),
                                          Image.asset(
                                            "assets/images/png/logo_apple_branding.png",
                                            width: widthScreen / 17,
                                            height: widthScreen / 16,
                                          ),
                                          Expanded(
                                              child: AutoSizeText(
                                            LocaleKeys.login_with_apple.tr(),
                                            minFontSize: 12,
                                            maxFontSize: 15,
                                            textAlign: TextAlign.center,
                                            style: GlobalStyles.boldStyle
                                                .copyWith(
                                                    color: ColorConstants()
                                                        .black1MBKE,
                                                    fontWeight:
                                                        FontWeight.normal),
                                          )),
                                        ],
                                      ),
                                      decoration: BoxDecoration(
                                        // color: FlutterFlowTheme.of(context).secondaryBackground,
                                        color: Colors.white,
                                        border: Border.all(
                                          color: ColorConstants().yellow5MBKE,
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(17),
                                      ),
                                    )
                                ],
                              ),
                              decoration: BoxDecoration(
                                // color: FlutterFlowTheme.of(context).secondaryBackground,
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(17),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 18,
                          ),
                          Expanded(child: SizedBox()),
                          Container(
                            color: ColorConstants().transparentMBKE,
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AutoSizeText(
                                      LocaleKeys.temsOfUse.tr() + " | ",
                                      minFontSize: 9,
                                      maxFontSize: 12,
                                      style: GlobalStyles.boldStyle.copyWith(
                                        color: ColorConstants().black1MBKE,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    AutoSizeText(
                                      LocaleKeys.security.tr() + " | ",
                                      minFontSize: 9,
                                      maxFontSize: 12,
                                      style: GlobalStyles.boldStyle.copyWith(
                                        color: ColorConstants().black1MBKE,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    AutoSizeText(
                                      LocaleKeys.disclaimer.tr() + " | ",
                                      minFontSize: 9,
                                      maxFontSize: 12,
                                      style: GlobalStyles.boldStyle.copyWith(
                                        color: ColorConstants().black1MBKE,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    AutoSizeText(
                                      LocaleKeys.guide.tr(),
                                      minFontSize: 9,
                                      maxFontSize: 12,
                                      style: GlobalStyles.boldStyle.copyWith(
                                        color: ColorConstants().black1MBKE,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                // AutoSizeText(
                                //   "Bản quyền 2023, Công ty TNHH Chứng khoán\nMay Bank Phát triển bởi InnoTech",
                                //   textAlign: TextAlign.center,
                                //   style: GlobalStyles.normalStyle.copyWith(
                                //     fontSize: 16,
                                //     color: ColorConstants().black1MBKE,
                                //     fontWeight: FontWeight.w400,
                                //   ),
                                // ),
                                Text(
                                  LocaleKeys.version.tr() + " " + version,
                                  textAlign: TextAlign.center,
                                  style: GlobalStyles.normalStyle.copyWith(
                                    fontSize: 14,
                                    color: ColorConstants().black1MBKE,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(
                                  height: 18,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
            ),
          ),
        ));
  }

  List<BiometricType>? _availableBiometrics;
  String _authorized = 'Not Authorized';
  bool _isAuthenticating = false;

  bool _showBio = true;
// mở màng hình face id
  Future<void> _authenticateWithBiometrics() async {
    print('object');
    biometricBloc.add(GetTypeBiometric(theFirst: false));
  }

  appBarLoginWidget() {
    return AppBar(
        elevation: 0,
        shadowColor: ColorConstants().transparentMBKE,
        backgroundColor: ColorConstants().transparentMBKE,
        actions: [
          IconLanguage(color: Colors.black),
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/supportonline');
            },
            child: SvgPicture.asset(
              'assets/images/svg/detail_icon.svg',
              height: 25,
              width: 25,
            ),
          ),
          SizedBox(
            width: 10,
          )
        ]);
  }

  Widget BiomatricButton() {
    return Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          color: ColorConstants.yellow2MBKED,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: SvgPicture.asset(
            'assets/images/svg/fingerprints_icon.svg',
            color: Colors.white,
            height: 25,
          ),
        ));
  }

  Future<void> showDialogPickingAPI(context) async {
    await showDialog<void>(
      context: context, useSafeArea: false,
      // barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return SizedBox(
          child: AlertDialog(
            titlePadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
            title: Container(
              color: ColorConstants.grey6MBKED,
              child: TextFormField(
                  onEditingComplete: () {
                    Navigator.pop(context);
                  },
                  controller: _link,
                  onChanged: (text) {},
                  obscureText: false,
                  decoration: InputDecoration(
                    suffixIcon: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      focusNode: FocusNode(skipTraversal: true),
                      child: Icon(
                        Icons.check,
                        color: ColorConstants().white1MBKE,
                        size: 25,
                      ),
                    ),

                    // hintStyle: FlutterFlowTheme.of(context).bodyText2,
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0x00000000),
                        width: 1,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(4.0),
                        topRight: Radius.circular(4.0),
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0x00000000),
                        width: 1,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(4.0),
                        topRight: Radius.circular(4.0),
                      ),
                    ),
                    errorBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0x00000000),
                        width: 1,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(4.0),
                        topRight: Radius.circular(4.0),
                      ),
                    ),
                    focusedErrorBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0x00000000),
                        width: 1,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(4.0),
                        topRight: Radius.circular(4.0),
                      ),
                    ),
                  ),
                  style: GlobalStyles.normalStyle.copyWith(
                      overflow: TextOverflow.ellipsis,
                      color: ColorConstants().white1MBKE,
                      fontSize: 12)),
            ),
            content: ListSelectLink(
              onChanged: (text) {
                setState(() {
                  _link.text = text;
                });
                savelink();
              },
            ),
            backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
          ),
        );
      },
    );
  }

  Widget TextFieldLoginName() {
    return TextFiledCustomLogin(
      controller: widget.customerIDController,
      text: LocaleKeys.login_name.tr(),
      hintText: LocaleKeys.Enter_account_number.tr(),
    );
  }

  Widget TextFiledPassword() {
    return TextFiledCustomLogin(
      controller: widget.passwordController,
      isPass: true,
      text: LocaleKeys.password.tr(),
      hintText: LocaleKeys.password.tr(),
    );
  }

  Widget savePassWord() {
    return Padding(
      padding: const EdgeInsets.all(7.0),
      child: Row(
        children: [
          SizedBox(
              height: 9.0,
              width: 9.0,
              child: Theme(
                data: ThemeData(
                  checkboxTheme: CheckboxThemeData(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    ),
                  ),
                  unselectedWidgetColor: ColorConstants().grey6MBKE,
                ),
                child: Checkbox(
                  value: widget.savePassword,
                  // checkColor: ColorConstants().black1MBKE,
                  fillColor: MaterialStateProperty.resolveWith<Color>(
                      (Set<MaterialState> states) {
                    return ColorConstants().mainColor;
                  }),
                  onChanged: (value) {
                    setState(() {
                      widget.savePassword = value!;
                      print("450/4 = ${450 / 4}");
                      // List<Object?> parameters = [
                      //   {
                      //     "type": 1,
                      //     "target": "TranslogsMsg",
                      //     "arguments": [
                      //       "CTG",
                      //       [
                      //         "27900|3000|385700|095123|1|",
                      //         "27900|1000|386700|095123|1|"
                      //       ]
                      //     ]
                      //   }
                      // ];
                      TradeLogItem tradeLogItem = TradeLogItem();
                      TradeLogResponseModel tradeLogResponseModel =
                          TradeLogResponseModel("symbol", 0, 0, 0,
                              DateTime.now(), true, "comfirmNo");

                      String parameters =
                          "[AAA, [10250|400|1270200|130200|1|2100000831|, 10250|100|1270300|130200|1|2100000832|, 10250|3500|1273800|130200|1|2100000833|]]";
                      String res = parameters
                          .toString()
                          .replaceAll("[", "")
                          .replaceAll("]", "");
                      List<String> list = res.split(",");
                      for (int i = 0; i < list.length; i++) {
                        if (i != 0) {
                          List<String> _list1 = list[i].split("|");
                          tradeLogItem.price = num.parse(_list1[0]);
                          tradeLogItem.vol = num.parse(_list1[1]);
                          // tradeLogItem.time = _list1[2];
                          tradeLogItem.time = _list1[3];
                          tradeLogItem.tranType = int.parse(_list1[4]);

                          // tradeLogItem. = _list1[5];
                        } else {
                          tradeLogItem.stockSymbol = list[0];
                        }
                      }
                      print(
                          "Duy: symbol ${tradeLogItem.stockSymbol}\n price ${tradeLogItem.price}\n quantity ${tradeLogItem.vol}\n tradeTime ${tradeLogItem.time}\n isBuy ${tradeLogItem.tranType}\n ");
                      // Map<String, dynamic> map = json.decode(res);
                      // print(res.toString());
                      // String res =
                      //     text.toString().replaceAll("[", "").replaceAll("]", "");
                    });
                  },
                ),
              )),
          SizedBox(
            width: 9,
          ),
          AutoSizeText(
            LocaleKeys.save_password.tr(),
            style: GlobalStyles.boldStyle.copyWith(
              fontSize: 11,
              color: ColorConstants().black1MBKE,
              fontWeight: FontWeight.normal,
            ),
            maxFontSize: 12,
            minFontSize: 9,
          ),
        ],
      ),
    );
  }

  Widget LoginButton() {
    return Expanded(
      child: InkWell(
        onTap: () {
          if (widget.customerIDController.text == "") {
            showErrorDialog(context, LocaleKeys.ECI041.tr(), null);
          } else if (widget.passwordController.text == "") {
            showErrorDialog(context, LocaleKeys.ECI042.tr(), null);
          } else {
            widget.authenticationBloc.add(AuthenticationLogin(
                customerId: widget.customerIDController.text,
                password: widget.passwordController.text,
                savePassword: widget.savePassword));
          }
        },
        child: Container(
            padding: EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: ColorConstants.yellow2MBKED,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: AutoSizeText(
                LocaleKeys.login.tr(),
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE, fontSize: 15),
              ),
            )),
      ),
    );
  }

  savelink() async {
    final SharedPreferences sharedPreferences = await prefs;
    setState(() {
      globals.linkURL = _link.text;
    });
    sharedPreferences.setString(
        'linkURL', _link.text ?? "https://apiapp.yuanta.com.vn/api");
  }
}
