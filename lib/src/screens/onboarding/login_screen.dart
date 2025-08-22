// ignore_for_file: unnecessary_new

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:local_auth/local_auth.dart';
import 'package:msvn/src/screens/onboarding/widget/custom_text_button.dart';
import 'package:msvn/src/screens/onboarding/widget/custom_text_field.dart';
import 'package:msvn/src/screens/onboarding/widget/listSelectLink.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_close.dart';
import 'package:msvn/src/widgets/icon_language.dart';
import 'package:msvn/src/widgets/keyboar_custom/content.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:shared/modules/biometric/bloc/biometric/biometric_bloc_public.dart';
import 'package:shared/modules/biometric/bloc/bloc_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:device_info_plus/device_info_plus.dart';
// class LoginForm extends StatefulWidget {
//   final AuthenticationBloc authenticationBloc;
//   final AuthenticationState state;
//   bool forgotDone;
//   final String? customerID;
//   final String? password;
//   PageController pagecontroller;
//   int indexPage;
//   TextEditingController customerIDController;
//   TextEditingController passwordController;
//   LoginForm(
//       {super.key,
//       required this.authenticationBloc,
//       required this.state,
//       required this.forgotDone,
//       this.customerID,
//       this.password,
//       required this.indexPage,
//       required this.pagecontroller,
//       required this.customerIDController,
//       required this.passwordController});
//   @override
//   // ignore: library_private_types_in_public_api
//   _LoginFormState createState() => _LoginFormState();
// }

// int login = 3;

// class _LoginFormState extends State<LoginForm> {
//   TextEditingController textEditingController = new TextEditingController(
//     text: "https://apiapp.yuanta.com.vn/api",
//   );
//   bool savePassword = false;
//   final GlobalKey<FormState> _key = GlobalKey<FormState>();
//   final _CaptchaController = TextEditingController();
//   var _IDCompanyController = TextEditingController();
//   TextEditingController _customerIDForgotController = TextEditingController();
//   List<String> greeting = ["Good moring", "Good afternoon", "Good evening"];
//   bool isPass = true;
//   bool authenticated = false;
//   late BiometricBloc biometricBloc;
//   @override
//   Widget build(BuildContext context) {
//     if (widget.forgotDone == true) {
//       _IDCompanyController.clear();
//       // _customerIDController.clear();
//     }
//     return BlocListener<AuthenticationBloc, AuthenticationState>(
//         bloc: widget.authenticationBloc,
//         listener: (context, state) {
//           // if (state is AuthenticationFailure) {
//           //   _passwordController.clear();
//           // }
//           // if (state is AppAutheticated) {
//           //   _passwordController.clear();

//           //   _customerIDController.clear();
//           // }
//         },
//         child: GestureDetector(
//           child: buildForm(context),
//           onTap: () {
//             FocusManager.instance.primaryFocus?.unfocus();
//           },
//         ));
//   }

//   final LocalAuthentication auth = LocalAuthentication();

//   int index = 0;
//   DateTime time = DateTime.now();
//   void getTime() {
//     if (time.hour > 6 && time.hour < 12) {
//       index = 0;
//     } else if (time.hour >= 12 && time.hour < 18) {
//       index = 1;
//     } else {
//       index = 2;
//     }
//     setState() {
//       index;
//     }
//   }

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     biometricBloc = BiometricBlocController().biometricBloc;
//     if (widget.customerIDController.text != "" &&
//         widget.passwordController.text != "") {
//       setState(() {
//         savePassword = true;
//       });
//     }
//     // if (widget.state is OnLoginBioetric) {
//     //   _showBio = true;
//     // } else {
//     //   _showBio = false;
//     // }

//     // _authenticateWithBiometrics();
//     // biometricBloc.add(GetTypeBiometric(theFirst: true));

//     // if (_showBio == true) {
//     //   Timer(Duration(seconds: 3), () {
//     //     _authenticateWithBiometrics();
//     //     setState(() {
//     //       _showBio = false;
//     //     });
//     //   });
//     //   _customerIDController = TextEditingController(text: widget.customerID);
//     //   _passwordController = TextEditingController(text: widget.password);
//     // }
//     getTime();
//   }

//   Widget buildForm(BuildContext context) {
//     return BlocListener<BiometricBloc, BiometricState>(
//       bloc: biometricBloc,
//       listener: (context, statebio) async {
//         print(statebio);
//         if (statebio is BiometricOn) {
//           print("ggggg: " + statebio.toString());
//           try {
//             setState(() {
//               _isAuthenticating = true;
//               _authorized = 'Authenticating';
//             });
//             authenticated = await auth.authenticate(
//               localizedReason: LocaleKeys.nouti_login_text_1.tr(),
//               options: const AuthenticationOptions(
//                 stickyAuth: true,
//                 biometricOnly: true,
//               ),
//             );
//             setState(() {
//               _isAuthenticating = false;
//               _authorized = 'Authenticating';
//             });
//             if (authenticated == true) {
//               // widget.authenticationBloc.add(BiometricUserLogin());
//               setState(() {
//                 _showBio = false;
//               });
//             } else {
//               setState(() {
//                 login = login - 1;
//               });
//               ShowToarCustom()
//                   .showError(LocaleKeys.cancel_login_with_biometrics.tr());
//               setState(() {
//                 _showBio = false;
//               });
//             }
//           } on PlatformException catch (e) {
//             setState(() {
//               login = login - 1;
//             });
//             ShowToarCustom().showError(LocaleKeys.not_support_biometrics.tr());

//             setState(() {
//               _isAuthenticating = false;
//               _authorized = 'Error - ${e.message}';
//             });
//             return;
//           }
//           if (!mounted) {
//             return;
//           }

//           final String message =
//               authenticated ? 'Authorized' : 'Not Authorized';
//           setState(() {
//             _authorized = message;
//           });
//           biometricBloc.emit(BiometricInitial());
//         }
//         if (statebio is BiometricOff) {
//           ShowToarCustom().showError(LocaleKeys.unregistered_biometrics.tr());
//           biometricBloc.emit(BiometricInitial());
//         } else {
//           biometricBloc.emit(BiometricInitial());
//         }
//       },
//       child: Form(
//         key: _key,
//         child: Scaffold(
//           backgroundColor: ColorConstants().transparentMBKE,
//           body: CustomScrollView(slivers: <Widget>[
//             SliverAppBar(
//               backgroundColor: ColorConstants().transparentMBKE,
//               elevation: 0,
//               shadowColor: ColorConstants().transparentMBKE,
//               actions: [
//                 IconLanguage(),
//                 iconSupport(),
//               ],
//             ),
//             SliverList(
//               delegate: new SliverChildListDelegate([
//                 textGreeting(),
//                 logoImage(),
//                 const SizedBox(height: 16),
//               ]),
//             ),
//             SliverToBoxAdapter(
//               child: widget.indexPage == 0
//                   ? SizedBox(
//                       height: login == 0
//                           ? GetSize().getHeight(context) * 2 / 3
//                           : GetSize().getHeight(context) * 1.5 / 3,
//                       child: containerGrey())
//                   : SizedBox(
//                       height: GetSize().getHeight(context) * 1.5 / 3,
//                       child: containerGrey()),
//             ),
//             SliverList(
//                 delegate: SliverChildListDelegate([
//               Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
//                 textButonTeamOfUse(),
//                 textButtonSecurity(),
//                 textButtonDisclaimer(),
//                 textButtonGuide(),
//               ]),
//               textBottom(),
//             ]))
//           ]),
//         ),
//       ),
//     );
//   }

//   Widget iconSupport() {
//     return IconButton(
//       onPressed: () {
//         Navigator.pushNamed(context, '/supportonline');
//       },
//       icon: SvgPicture.asset('assets/images/svg/detail_icon.svg'),
//     );
//   }

//   Future<void> _launchUrl(String url) async {
//     // if (!await canLaunch(url)) {
//     await launchUrlString(url, mode: LaunchMode.externalNonBrowserApplication);
//     // } else {
//     //   throw "Counl";
//     // }
//   }

//   Widget textGreeting() {
//     return Text(
//       greeting[index],
//       textAlign: TextAlign.center,
//       style: GoogleFonts.sacramento(
//           color: index == 3
//               ? ColorConstants().white1MBKE
//               : ColorConstants().grey1MBKE,
//           fontSize: 40),
//     );
//   }

//   void _onChanged(dynamic val) => debugPrint(val.toString());
//   Widget logoImage() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(45, 15, 45, 15),
//       child: InkWell(
//           onTap: () {
//             showDialog<void>(
//               context: context, useSafeArea: false,
//               // barrierDismissible: false, // user must tap button!
//               builder: (BuildContext context) {
//                 return SizedBox(
//                   child: AlertDialog(
//                     titlePadding: EdgeInsets.fromLTRB(10, 10, 10, 0),
//                     title: Container(
//                       color: ColorConstants.grey6MBKED,
//                       child: TextFormField(
//                           onEditingComplete: () {
//                             Navigator.pop(context);
//                           },
//                           controller: textEditingController,
//                           obscureText: false,
//                           decoration: InputDecoration(
//                             suffixIcon: InkWell(
//                               onTap: () {
//                                 Navigator.pop(context);
//                               },
//                               focusNode: FocusNode(skipTraversal: true),
//                               child: Icon(
//                                 Icons.check,
//                                 color: ColorConstants().white1MBKE,
//                                 size: 25,
//                               ),
//                             ),

//                             // hintStyle: FlutterFlowTheme.of(context).bodyText2,
//                             enabledBorder: UnderlineInputBorder(
//                               borderSide: BorderSide(
//                                 color: Color(0x00000000),
//                                 width: 1,
//                               ),
//                               borderRadius: const BorderRadius.only(
//                                 topLeft: Radius.circular(4.0),
//                                 topRight: Radius.circular(4.0),
//                               ),
//                             ),
//                             focusedBorder: UnderlineInputBorder(
//                               borderSide: BorderSide(
//                                 color: Color(0x00000000),
//                                 width: 1,
//                               ),
//                               borderRadius: const BorderRadius.only(
//                                 topLeft: Radius.circular(4.0),
//                                 topRight: Radius.circular(4.0),
//                               ),
//                             ),
//                             errorBorder: UnderlineInputBorder(
//                               borderSide: BorderSide(
//                                 color: Color(0x00000000),
//                                 width: 1,
//                               ),
//                               borderRadius: const BorderRadius.only(
//                                 topLeft: Radius.circular(4.0),
//                                 topRight: Radius.circular(4.0),
//                               ),
//                             ),
//                             focusedErrorBorder: UnderlineInputBorder(
//                               borderSide: BorderSide(
//                                 color: Color(0x00000000),
//                                 width: 1,
//                               ),
//                               borderRadius: const BorderRadius.only(
//                                 topLeft: Radius.circular(4.0),
//                                 topRight: Radius.circular(4.0),
//                               ),
//                             ),
//                           ),
//                           style: GlobalStyles.normalStyle.copyWith(
//                               overflow: TextOverflow.ellipsis,
//                               color: ColorConstants().white1MBKE,
//                               fontSize: 12)),
//                     ),
//                     content: ListSelectLink(
//                       onChanged: (text) {
//                         textEditingController.text = text;
//                       },
//                     ),
//                     backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
//                   ),
//                 );
//               },
//             );
//           },
//           child: Image.asset('assets/images/png/logoApp.png', height: 60)),
//     );
//   }

//   Widget containerGrey() {
//     late AuthenticationBloc authenticationBloc;
//     return PageView(
//       /// [PageView.scrollDirection] defaults to [Axis.horizontal].
//       /// Use [Axis.vertical] to scroll vertically.
//       controller: widget.pagecontroller,
//       physics: NeverScrollableScrollPhysics(),
//       children: <Widget>[
//         Center(
//           child: Container(
//             constraints: BoxConstraints(
//               minHeight: GetSize().getHeight(context) * 1.2 / 3,
//             ),

//             margin: const EdgeInsets.fromLTRB(45, 15, 45, 15),
//             padding: const EdgeInsetsDirectional.fromSTEB(30, 0, 30, 0),
//             // ignore: sort_child_properties_last
//             child: SingleChildScrollView(
//               physics: NeverScrollableScrollPhysics(),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   textFieldCustomerID(),
//                   textFieldPassword(),
//                   if (login == 0) ...[
//                     Padding(
//                       padding: const EdgeInsets.only(top: 10.0, bottom: 10),
//                       child: Image.network(
//                           'https://kinsta.com/wp-content/uploads/2021/10/google-cache.jpg'),
//                     ),
//                     Container(
//                       width: double.infinity,
//                       alignment: Alignment.topRight,
//                       child: InkWell(
//                         child: Icon(
//                           Icons.replay,
//                           color: ColorConstants().white1MBKE,
//                           size: 25,
//                         ),
//                       ),
//                     ),
//                     textFieldCaptcha()
//                   ],
//                   rowSavePassword(),
//                   // Generated code for this Container Widget...

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       loginButton(),
//                       iconButtonFinger(),
//                     ],
//                   ),

//                   Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         forgotPassWord(),
//                         openAccout(),
//                       ]),
//                 ],
//               ),
//             ),
//             decoration: BoxDecoration(
//               color: Color.fromRGBO(196, 196, 196, 0.395),
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//         ),
//         Center(
//           child: Container(
//             constraints: BoxConstraints(
//               minHeight: GetSize().getHeight(context) * 1.2 / 3,
//               minWidth: GetSize().getWidth(context) * 5 / 6,
//             ),
//             margin: const EdgeInsets.fromLTRB(45, 15, 45, 15),
//             padding: const EdgeInsetsDirectional.fromSTEB(30, 0, 30, 0),
//             // ignore: sort_child_properties_last
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 textFieldCustomerIDForgot(),
//                 textFieldIDCompany(),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [requestButton(), returnButton()],
//                 ),
//               ],
//             ),
//             decoration: BoxDecoration(
//               color: Color.fromRGBO(196, 196, 196, 0.395),
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

// //child containerGrey
//   Widget textFieldCustomerID() {
//     return CustomTextField(
//       controller: widget.customerIDController,
//       text: LocaleKeys.customId.tr(),
//       hintText: LocaleKeys.customId.tr(),
//     );
//   }

//   Widget textFieldPassword() {
//     return CustomTextField(
//       controller: widget.passwordController,
//       text: LocaleKeys.password.tr(),
//       hintText: LocaleKeys.password.tr(),
//       isPass: true,
//     );
//   }

//   Widget textFieldCustomerIDForgot() {
//     return CustomTextField(
//       controller: _customerIDForgotController,
//       text: LocaleKeys.customId.tr(),
//       hintText: LocaleKeys.customId.tr(),
//     );
//   }

//   Widget textFieldIDCompany() {
//     return CustomTextField(
//       controller: _IDCompanyController,
//       text: LocaleKeys.personal_ID_Company_code.tr(),
//       hintText: LocaleKeys.personal_ID_Company_code.tr(),
//     );
//   }

//   Widget textFieldCaptcha() {
//     return CustomTextField(
//       controller: _CaptchaController,
//       text: "Captcha",
//       hintText: "Captcha code",
//       isPass: false,
//     );
//   }

//   Widget rowSavePassword() {
//     return Container(
//       margin: EdgeInsets.only(bottom: 5, top: 5),
//       child: InkWell(
//         onTap: () {
//           savePassword = !savePassword;
//           setState(() {});
//         },
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             textSavePassword(),
//             switchSavePassword(),
//           ],
//         ),
//       ),
//     );
//   }

// //child rowSavePassword
//   Widget switchSavePassword() {
//     return FlutterSwitch(
//       toggleColor: ColorConstants().white1MBKE,
//       activeColor: ColorConstants().yellow1MBKE,
//       inactiveColor: ColorConstants().grey4MBKE,
//       width: 60.0,
//       height: 35.0,
//       valueFontSize: 25.0,
//       toggleSize: 20.0,
//       value: savePassword,
//       borderRadius: 30.0,
//       padding: 8.0,
//       showOnOff: false,
//       onToggle: (val) {
//         setState(() {
//           savePassword = val;
//         });
//       },
//     );
//   }

//   Widget textSavePassword() {
//     return Text(
//       LocaleKeys.save_password.tr(),
//       style: GlobalStyles.boldStyle
//           .copyWith(color: ColorConstants().grey2MBKE, fontSize: 12),
//     );
//   }

// //child containerGrey
//   Future _Event() async {
//     final SharedPreferences sharedPreferences = await prefs;
//     sharedPreferences.setString('linkURL',
//         textEditingController.text ?? "https://apiapp.yuanta.com.vn/api");

//     widget.authenticationBloc.add(AuthenticationLogin(
//         customerId: widget.customerIDController.text,
//         password: widget.passwordController.text,
//         savePassword: savePassword));
//     return true;
//   }

//   Widget requestButton() {
//     return InkWell(
//       onTap: () {
//         if (_customerIDForgotController.text == "") {
//           // dialogNotification(
//           //     context,
//           //     LocaleKeys.notification.tr(),
//           //     Text(
//           //       LocaleKeys.successful_language_change.tr(),
//           //       overflow: TextOverflow.clip,
//           //       textAlign: TextAlign.center,
//           //       style: GlobalStyles.normalStyle
//           //           .copyWith(fontSize: 12, color: ColorConstants().grey6MBKE),
//           //     ),
//           //     null,
//           //     true);

//           showErrorDialog(context, LocaleKeys.ECI041.tr(), () {
//             Navigator.pop(context);
//           });
//         } else if (_customerIDForgotController.text == "") {
//           showErrorDialog(context, LocaleKeys.ECI701.tr(), () {
//             Navigator.pop(context);
//           });
//         } else {
//           // widget.authenticationBloc.add(ForgotPassword(
//           //     identityCard: _IDCompanyController.text,
//           //     customerId: _customerIDForgotController.text));
//         }
//       },
//       child: Container(
//         height: 35,
//         width: (GetSize().getWidth(context) - 90) * 3 / 8,
//         // ignore: sort_child_properties_last
//         child: Center(
//           child: AutoSizeText(
//             'Yêu cầu',
//             style: GlobalStyles.boldStyle.copyWith(
//               fontSize: 14,
//               color: ColorConstants().grey2MBKE,
//             ),
//           ),
//         ),
//         decoration: BoxDecoration(
//           color: ColorConstants().yellow1MBKE,
//           borderRadius: BorderRadius.circular(3),
//         ),
//       ),
//     );
//   }

//   Widget returnButton() {
//     return InkWell(
//       onTap: () {
//         widget.pagecontroller.animateToPage(
//           0,
//           duration: const Duration(milliseconds: 400),
//           curve: Curves.easeInOut,
//         );
//         widget.indexPage--;
//         setState(() {
//           widget.indexPage;
//         });
//       },
//       child: Container(
//         height: 35,
//         width: (GetSize().getWidth(context) - 90) * 3 / 8,
//         // ignore: sort_child_properties_last
//         child: Center(
//           child: AutoSizeText(
//             LocaleKeys.Back.tr(),
//             style: GlobalStyles.boldStyle.copyWith(
//               fontSize: 14,
//               color: ColorConstants().grey2MBKE,
//             ),
//           ),
//         ),
//         decoration: BoxDecoration(
//           color: ColorConstants().yellow1MBKE,
//           borderRadius: BorderRadius.circular(3),
//         ),
//       ),
//     );
//   }

//   Widget loginButton() {
//     return InkWell(
//       onTap: () {
//         if (_key.currentState?.validate() ?? true) {
//           _Event();
//         } else {}
//       },
//       child: Container(
//         height: 35,
//         width: (GetSize().getWidth(context) - 90) * 5 / 8,
//         // ignore: sort_child_properties_last
//         child: Center(
//           child: AutoSizeText(
//             LocaleKeys.login.tr(),
//             style: GlobalStyles.boldStyle.copyWith(
//               fontSize: 14,
//               color: ColorConstants().grey2MBKE,
//             ),
//           ),
//         ),
//         decoration: BoxDecoration(
//           color: ColorConstants().black1MBKE,
//           borderRadius: BorderRadius.circular(3),
//         ),
//       ),
//     );
//   }

// //dđể ta5m sự kiện nhấn nút mở face id
//   Widget iconButtonFinger() {
//     return InkWell(
//       onTap: _authenticateWithBiometrics,
//       child: SvgPicture.asset(
//         'assets/images/svg/fingerprints_icon.svg',
//         color: ColorConstants().black1MBKE,
//         height: (GetSize().getWidth(context) - 90) / 8,
//       ),
//     );
//   }

//   Widget forgotPassWord() {
//     return CustomTextButton(
//         text: LocaleKeys.forgotPassword.tr(),
//         onTap: () {
//           widget.pagecontroller.animateToPage(
//             1,
//             duration: const Duration(milliseconds: 400),
//             curve: Curves.easeInOut,
//           );
//           widget.indexPage++;
//           setState(() {
//             widget.indexPage;
//           });
//         });
//   }

//   Widget openAccout() {
//     return CustomTextButton(
//       text: LocaleKeys.openAccount.tr(),
//       onTap: () {},
//     );
//   }

//   Widget textButonTeamOfUse() {
//     return CustomTextButton(
//       text: LocaleKeys.temsOfUse.tr(),
//       onTap: () {
//         _launchUrl("https://pub.dev/packages/url_launcher");
//       },
//       unline: true,
//     );
//   }

//   Widget textButtonSecurity() {
//     return CustomTextButton(
//       text: LocaleKeys.security.tr(),
//       onTap: () {},
//       unline: true,
//     );
//   }

//   Widget textButtonDisclaimer() {
//     return CustomTextButton(
//       text: LocaleKeys.disclaimer.tr(),
//       onTap: () {},
//       unline: true,
//     );
//   }

//   Widget textButtonGuide() {
//     return CustomTextButton(
//       text: LocaleKeys.guide.tr(),
//       onTap: () {
//         Navigator.pushNamed(context, '/setting');
//       },
//       unline: true,
//     );
//   }

//   Widget textBottom() {
//     return Padding(
//       padding: const EdgeInsets.all(15.0),
//       child: AutoSizeText(
//         LocaleKeys.copyrightInnoTech.tr(),
//         style: GlobalStyles.boldStyle
//             .copyWith(fontSize: 11, color: ColorConstants().grey2MBKE),
//         textAlign: TextAlign.center,
//         overflow: TextOverflow.clip,
//       ),
//     );
//   }

//   List<BiometricType>? _availableBiometrics;
//   String _authorized = 'Not Authorized';
//   bool _isAuthenticating = false;

//   bool _showBio = true;
// //mở màng hình face id
//   Future<void> _authenticateWithBiometrics() async {
//     print('object');
//     biometricBloc.add(GetTypeBiometric(theFirst: false));
//   }
// }

class LoginForm extends StatelessWidget {
  const LoginForm({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        // Remove the debug banner
        debugShowCheckedModeBanner: false,
        title: 'KindaCode.com',
        theme: ThemeData(
          primarySwatch: Colors.amber,
        ),
        home: const HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Map? _info;

  // This function is triggered when the floating button gets pressed
  void _getInfo() async {
    // Instantiating the plugin
    final deviceInfoPlugin = DeviceInfoPlugin();

    final result = await deviceInfoPlugin.deviceInfo;
    setState(() {
      _info = result.data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KindaCode.com')),
      body: _info != null
          ? Padding(
              padding: const EdgeInsets.all(20),
              child: ListView(
                children: _info!.entries
                    .map((e) => Wrap(
                          children: [
                            Text(
                              "${e.key} :",
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.red),
                            ),
                            const SizedBox(
                              width: 15,
                            ),
                            Text(
                              e.value.toString(),
                              style: const TextStyle(
                                fontSize: 18,
                              ),
                            )
                          ],
                        ))
                    .toList(),
              ),
            )
          : const Center(
              child: Text('Press the button'),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _getInfo,
        child: const Icon(Icons.info),
      ),
    );
  }
}
