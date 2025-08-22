import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/config/switch_authentication_type.dart';
import 'package:msvn/src/enums/authentication_type.dart';
import 'package:msvn/src/screens/advance_money_msvn/widget/OTPInput.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/widgets/dialog/dialog_cicurl.dart'; 
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared/modules/user_information/bloc/user_information/user_information_bloc_public.dart';

class ConfirmAdvanceDialog extends StatefulWidget {
  num advanceAamount;
  num applicationFee;
  num actuallyReceived;
  String messObject;
  Function(String, bool) onConfirm;
  AdvanceMoneyBloc advaceMoneyBloc;
  String Pin;
  ConfirmAdvanceDialog(
      {super.key,
      required this.advanceAamount,
      required this.applicationFee,
      required this.messObject,
      required this.actuallyReceived,
      required this.onConfirm,
      required this.advaceMoneyBloc,
      required this.Pin});

  @override
  State<ConfirmAdvanceDialog> createState() => _ConfirmAdvanceDialogState();
}

class _ConfirmAdvanceDialogState extends State<ConfirmAdvanceDialog> {
  TextEditingController _staticController = new TextEditingController();
  String otpType = "16";
  String messObjectVI = "";

  AuthenticationType authenticationType = AuthenticationType.STATIC_PIN;

  late UserInformationBloc userInformationBloc;
  AuthenticationType typeConfirm = AuthenticationType.OTP;
  bool isPassword = true;
  bool savePin = false;
  bool _staticNotData = true;
  @override
  void initState() {
    // TODO: implement initState
    userInformationBloc = UserInformationController().userInformationBloc;
    userInformationBloc.add(GetUserInformation(isBVSC: true));
    _staticController.addListener(() {
      if (_staticController.text == "") {
        setState(() {
          _staticNotData = true;
        });
      } else {
        _staticNotData = false;
      }
    });
    if (widget.Pin != "") {
      setState(() {
        _staticController.text = widget.Pin;
        savePin = true;
      });
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Stack(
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
            insetPadding: EdgeInsets.only(
              left: 18,
              right: 18,
              // bottom: 188,
            ),
            backgroundColor:
                Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
            child: GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                  child: Container(
                    padding: EdgeInsets.all(20),
                    constraints: BoxConstraints(
                      minWidth: 400,
                      maxWidth: 1500,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            LocaleKeys.amount_of_advance.tr() + " ",
                            style: GlobalStyles.normalStyle.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: textSize,
                                color: ColorConstants().mainColor),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            widget.advanceAamount.convertNumberUS(),
                            style: GlobalStyles.normalStyle.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: textSize,
                                color: ColorConstants().white1MBKE),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            LocaleKeys.advance_fee.tr(),
                            style: GlobalStyles.normalStyle.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: textSize,
                                color: ColorConstants().mainColor),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            widget.applicationFee.convertNumberUS(),
                            style: GlobalStyles.normalStyle.copyWith(
                                fontSize: textSize,
                                color: ColorConstants().white1MBKE),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            LocaleKeys.net_amount_received.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: textSize,
                                color: ColorConstants().mainColor),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            widget.actuallyReceived.convertNumberUS(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: titleSize,
                                color: ColorConstants().white1MBKE),
                          ),
                          SizedBox(
                            height: 15,
                          ),

                          Column(
                            children: [
                              if (widget.messObject == "SMS sent") ...[
                                Text(
                                  LocaleKeys.VerificationCode.tr(),
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.clip,
                                  style: GlobalStyles.normalStyle.copyWith(
                                      fontStyle: FontStyle.italic,
                                      fontWeight: FontWeight.w500,
                                      fontSize: textSize,
                                      color: ColorConstants().mainColor),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 10, right: 10),
                                  child: Form(
                                    child: PinCodeTextField(
                                      appContext: context,
                                      pastedTextStyle: TextStyle(
                                        color: Colors.green.shade600,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      length: 6,
                                      keyboardType: TextInputType.number,
                                      obscureText: false,
                                      obscuringCharacter: '*',
                                      animationType: AnimationType.fade,
                                      validator: (v) {},
                                      controller: _staticController,
                                      pinTheme: PinTheme(
                                        shape: PinCodeFieldShape.underline,
                                        borderRadius: BorderRadius.circular(5),
                                        fieldHeight: 45,
                                        fieldWidth: 35,
                                        inactiveFillColor: Theme.of(context)
                                            .dialogBackgroundColor
                                            .withOpacity(0.5),
                                        inactiveColor: Colors.white,
                                        selectedColor:
                                            ColorConstants().mainColor,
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
                                      textStyle: GlobalStyles2.normalStyle
                                          .copyWith(
                                              fontSize: 25,
                                              color: Theme.of(context)
                                                  .primaryColorDark),
                                      // backgroundColor: Color,
                                      enableActiveFill: true,

                                      boxShadows: [
                                        BoxShadow(
                                          offset: Offset(0, 1),
                                          color: Colors.black12,
                                          blurRadius: 10,
                                        )
                                      ],
                                      onCompleted: (v) {
                                        print("onCompleted: " + v.toString());
                                        // setState(() {
                                        //   _code = v;
                                        //   print("your code: $_code");
                                        // });
                                        // if (_code.length == 6) {
                                        //   checkInput(context);
                                        // }
                                        if (v.length == 6) {
                                          widget.onConfirm(v, false);
                                        }
                                      },

                                      onChanged: (value) {
                                        print("onChanged: " + value.toString());
                                        // setState(() {
                                        //   _code = "";
                                        //   _code = value;
                                        // });
                                        // if (!_onEditing) {
                                        //   FocusScope.of(context).unfocus();
                                        // }
                                        // ;
                                        // if (value.length == 6) {
                                        //   widget.onConfirm(value, false);
                                        // }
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
                                BlocBuilder<AdvanceMoneyBloc,
                                        AdvanceMoneyState>(
                                    bloc: widget.advaceMoneyBloc,
                                    builder:
                                        (context, AdvanceMoneyState state) {
                                      if (state is AdvanceMoneySubmitError) {
                                        if (state.retCode == null) {
                                          return Text(
                                            state.message!,
                                            textAlign: TextAlign.left,
                                            overflow: TextOverflow.clip,
                                            style: GlobalStyles.normalStyle
                                                .copyWith(
                                                    fontWeight: FontWeight.w300,
                                                    fontSize: textSize,
                                                    color: ColorConstants()
                                                        .red1MBKE),
                                          );
                                        } else {
                                          return Padding(
                                            padding: EdgeInsets.only(top: 10),
                                            child: Text(
                                              getCodeECS(
                                                int.parse(state.retCode!),
                                              ),
                                              textAlign: TextAlign.left,
                                              overflow: TextOverflow.clip,
                                              style: GlobalStyles.normalStyle
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.w300,
                                                      fontSize: textSize,
                                                      color: ColorConstants()
                                                          .red1MBKE),
                                            ),
                                          );
                                        }
                                      } else
                                        return SizedBox();
                                    }),
                              ] else ...[
                                Text(
                                  LocaleKeys.Pincode.tr(),
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.clip,
                                  style: GlobalStyles.normalStyle.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: textSize,
                                      fontStyle: FontStyle.italic,
                                      color: ColorConstants().mainColor),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: _staticController,
                                        onChanged: (text) {
                                          // setState(() {
                                          //   _staticController.text = text;
                                          // });
                                        },
                                        obscureText: isPassword,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.all(3),
                                          isCollapsed: true,
                                          // hintText: '[Some hint text...]',
                                          // hintStyle: FlutterFlowTheme.of(context).bodyText2,
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFF0054C4),
                                              width: 1,
                                            ),
                                            borderRadius:
                                                const BorderRadius.only(
                                              topLeft: Radius.circular(4.0),
                                              topRight: Radius.circular(4.0),
                                            ),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFF0054C4),
                                              width: 1,
                                            ),
                                            borderRadius:
                                                const BorderRadius.only(
                                              topLeft: Radius.circular(4.0),
                                              topRight: Radius.circular(4.0),
                                            ),
                                          ),
                                          errorBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0x00000000),
                                              width: 1,
                                            ),
                                            borderRadius:
                                                const BorderRadius.only(
                                              topLeft: Radius.circular(4.0),
                                              topRight: Radius.circular(4.0),
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFF0054C4),
                                              width: 1,
                                            ),
                                            borderRadius:
                                                const BorderRadius.only(
                                              topLeft: Radius.circular(4.0),
                                              topRight: Radius.circular(4.0),
                                            ),
                                          ),
                                        ),
                                        style: GlobalStyles2.normalStyle
                                            .copyWith(
                                                color: Colors.white,
                                                fontSize: textSize),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text(
                                      LocaleKeys.Save_Pin.tr(),
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: 15,
                                          color: ColorConstants().grey6MBKE),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    CupertinoSwitch(
                                        activeColor: ColorConstants().mainColor,
                                        value: savePin,
                                        onChanged: (value) {
                                          setState(() {
                                            savePin = value;
                                          });
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        }),
                                  ],
                                ),
                                BlocBuilder<AdvanceMoneyBloc,
                                        AdvanceMoneyState>(
                                    bloc: widget.advaceMoneyBloc,
                                    builder:
                                        (context, AdvanceMoneyState state) {
                                      if (state is AdvanceMoneySubmitError) {
                                        if (state.retCode == null) {
                                          return SizedBox(
                                            width: double.infinity,
                                            child: Padding(
                                              padding: EdgeInsets.only(top: 10),
                                              child: Text(
                                                state.message!,
                                                textAlign: TextAlign.left,
                                                overflow: TextOverflow.clip,
                                                style: GlobalStyles.normalStyle
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w300,
                                                        fontSize: textSize,
                                                        color: ColorConstants()
                                                            .red1MBKE),
                                              ),
                                            ),
                                          );
                                        } else {
                                          return SizedBox(
                                            width: double.infinity,
                                            child: Padding(
                                              padding: EdgeInsets.only(top: 10),
                                              child: Text(
                                                getCodeECS(
                                                  int.parse(state.retCode!),
                                                ),
                                                textAlign: TextAlign.left,
                                                overflow: TextOverflow.clip,
                                                style: GlobalStyles.normalStyle
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w300,
                                                        fontSize: textSize,
                                                        color: ColorConstants()
                                                            .red1MBKE),
                                              ),
                                            ),
                                          );
                                        }
                                      } else
                                        return SizedBox();
                                    }),
                              ],
                            ],
                          ),
                          //Row button submit
                          Padding(
                            padding: const EdgeInsets.only(top: 30, bottom: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      // if (widget.onTapCancel != null) {
                                      //   widget.onTapCancel!();
                                      // }

                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 50,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Theme.of(context).shadowColor,
                                      ),
                                      child: Text(
                                        LocaleKeys.Cancel.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: textSize - 1,
                                          color: Theme.of(context)
                                              .primaryColorDark,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: BlocBuilder<AdvanceMoneyBloc,
                                          AdvanceMoneyState>(
                                      bloc: widget.advaceMoneyBloc,
                                      builder: (BuildContext context,
                                          AdvanceMoneyState state) {
                                        if (state
                                            is AdvanceMoneySubmitNewLoading) {
                                          return Center(
                                            child: CircularProgressIndicator(
                                              color: ColorConstants().mainColor,
                                            ),
                                          );
                                        } else {
                                          return CustomButton(
                                              color: _staticNotData == false
                                                  ? ColorConstants().mainColor
                                                  : ColorConstants()
                                                      .mainColor
                                                      .withOpacity(0.4),
                                              // enable:
                                              //     _staticController.text != ""
                                              //         ? true
                                              //         : false,
                                              title: LocaleKeys.Confirm.tr(),
                                              function: _staticNotData == false
                                                  ? () {
                                                      print("butonnn");
                                                      widget.onConfirm(
                                                          _staticController
                                                              .text,
                                                          savePin);
                                                    }
                                                  : () {});
                                        }
                                      }),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    // return Scaffold(
    //   backgroundColor: Colors.transparent,
    //   body: InkWell(
    //     onTap: () {
    //       FocusManager.instance.primaryFocus?.unfocus();
    //     },
    //     child: Stack(
    //       children: [
    //         ClipRRect(
    //           child: BackdropFilter(
    //               filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
    //               child: Container(
    //                 width: double.infinity,
    //                 height: double.infinity,
    //               )),
    //         ),
    //         Dialog(
    //           insetPadding: EdgeInsets.only(
    //             left: 18,
    //             right: 18,
    //             // bottom: 188,
    //           ),
    //           shape: RoundedRectangleBorder(
    //             //<-- SEE HERE
    //             borderRadius: BorderRadius.all(Radius.circular(8)),
    //             // side: BorderSide(
    //             //   color: Colors.greenAccent,
    //             // ),
    //           ),
    //           child: MediaQuery(
    //             data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
    //             child: Padding(
    //               padding: EdgeInsets.fromLTRB(20, 15, 20, 15),
    //               child: SizedBox(
    //                 height: 360,
    //                 child: ListView(
    //                   children: [
    //                     Text(
    //                       LocaleKeys.amount_of_advance.tr() + " ",
    //                       style: GlobalStyles.normalStyle.copyWith(
    //                           fontWeight: FontWeight.w500,
    //                           fontSize: textSize,
    //                           color: ColorConstants().mainColor),
    //                     ),
    //                     SizedBox(
    //                       height: 10,
    //                     ),
    //                     Text(
    //                       num.parse(widget.advanceAamount).convertNumberUS(),
    //                       style: GlobalStyles.normalStyle.copyWith(
    //                           fontWeight: FontWeight.w600,
    //                           fontSize: textSize,
    //                           color: ColorConstants().white1MBKE),
    //                     ),
    //                     SizedBox(
    //                       height: 15,
    //                     ),
    //                     Text(
    //                       LocaleKeys.advance_fee.tr(),
    //                       style: GlobalStyles.normalStyle.copyWith(
    //                           fontWeight: FontWeight.w500,
    //                           fontSize: textSize,
    //                           color: ColorConstants().mainColor),
    //                     ),
    //                     SizedBox(
    //                       height: 10,
    //                     ),
    //                     Text(
    //                       widget.applicationFee,
    //                       style: GlobalStyles.normalStyle.copyWith(
    //                           fontSize: textSize,
    //                           color: ColorConstants().white1MBKE),
    //                     ),
    //                     SizedBox(
    //                       height: 15,
    //                     ),
    //                     Text(
    //                       LocaleKeys.net_amount_received.tr(),
    //                       style: GlobalStyles.normalStyle.copyWith(
    //                           fontWeight: FontWeight.w500,
    //                           fontSize: textSize,
    //                           color: ColorConstants().mainColor),
    //                     ),
    //                     SizedBox(
    //                       height: 10,
    //                     ),
    //                     Text(
    //                       widget.actuallyReceived,
    //                       style: GlobalStyles.normalStyle.copyWith(
    //                           fontWeight: FontWeight.w600,
    //                           fontSize: titleSize,
    //                           color: ColorConstants().white1MBKE),
    //                     ),
    //                     SizedBox(
    //                       height: 15,
    //                     ),
    //                     BlocListener<AdvanceMoneyBloc, AdvanceMoneyState>(
    //                         bloc: widget.advaceMoneyBloc,
    //                         listener: (BuildContext context,
    //                             AdvanceMoneyState state) {
    //                           print(
    //                               "UserInformationState: " + state.toString());

    //                           if (state is AdvanceMoneyNewCashDone) {
    //                             setState(() {
    //                               messObject = state.messObjectEN;
    //                               messObjectVI = state.messObject;
    //                               partnerCode =
    //                                   state.advanceNewCasResponse!.partnerCode!;
    //                               if (state.pin != "") {
    //                                 _staticController.text = state.pin;
    //                                 savePin = true;
    //                               }
    //                             });
    //                             print("confirm tab: " + messObject);
    //                           }
    //                           // currentUserData.inforUser[0].au

    //                           // if (state is UserInformationError) {
    //                           //   Navigator.pop(context);
    //                           //   if (state.retcode == null) {
    //                           //     showErrorDialog(
    //                           //         context, getCodeECS(int.parse(state.message!)), () {
    //                           //       // userInformationBloc.emit(UserInformationInitial());
    //                           //       Navigator.pop(context);
    //                           //     });
    //                           //   } else {
    //                           //     showErrorDialog(
    //                           //         context, getCodeECS(int.parse(state.retcode!)), () {
    //                           //       // userInformationBloc.emit(UserInformationInitial());
    //                           //       Navigator.pop(context);
    //                           //     });
    //                           //   }
    //                           //   userInformationBloc.emit(UserInformationInitial());
    //                           // }
    //                           // if (state is UserInformationLoading) {
    //                           //   dialogCircular(context);
    //                           //   // Timer(const Duration(milliseconds: 5000), () {
    //                           //   //   Navigator.pop(context);
    //                           //   // });
    //                           // }
    //                           // if (state is UserInformationGetValidateAuthenDone) {
    //                           //   setState(() {
    //                           //     authenTransactionId = state.authenTransactionID;
    //                           //   });
    //                           //   Navigator.pop(context);
    //                           //   userInformationBloc.emit(UserInformationInitial());
    //                           //   // userInformationBloc.add(GetUserInformation());
    //                           // }
    //                         },
    //                         child: Column(
    //                           children: [
    //                             if (partnerCode != "0") ...[
    //                               Padding(
    //                                 padding: EdgeInsets.only(top: 10),
    //                                 child: Text(
    //                                   messObjectVI,
    //                                   textAlign: TextAlign.left,
    //                                   overflow: TextOverflow.clip,
    //                                   style: GlobalStyles.normalStyle.copyWith(
    //                                       fontWeight: FontWeight.w300,
    //                                       fontSize: textSize,
    //                                       color: ColorConstants().red1MBKE),
    //                                 ),
    //                               )
    //                             ] else if (messObject == "SMS sent") ...[
    //                               Text(
    //                                 LocaleKeys.VerificationCode.tr(),
    //                                 textAlign: TextAlign.left,
    //                                 overflow: TextOverflow.clip,
    //                                 style: GlobalStyles.normalStyle.copyWith(
    //                                     fontWeight: FontWeight.w500,
    //                                     fontSize: textSize,
    //                                     color: ColorConstants().mainColor),
    //                               ),
    //                               Padding(
    //                                 padding:
    //                                     EdgeInsets.only(left: 10, right: 10),
    //                                 child: Form(
    //                                   child: PinCodeTextField(
    //                                     appContext: context,
    //                                     pastedTextStyle: TextStyle(
    //                                       color: Colors.green.shade600,
    //                                       fontWeight: FontWeight.bold,
    //                                     ),
    //                                     length: 6,
    //                                     obscureText: false,
    //                                     obscuringCharacter: '*',
    //                                     animationType: AnimationType.fade,
    //                                     validator: (v) {},
    //                                     controller: _staticController,
    //                                     pinTheme: PinTheme(
    //                                       shape: PinCodeFieldShape.underline,
    //                                       borderRadius:
    //                                           BorderRadius.circular(5),
    //                                       fieldHeight: 45,
    //                                       fieldWidth: 35,
    //                                       inactiveFillColor: Theme.of(context)
    //                                           .dialogBackgroundColor
    //                                           .withOpacity(0.5),
    //                                       inactiveColor: Colors.white,
    //                                       selectedColor:
    //                                           ColorConstants().mainColor,
    //                                       selectedFillColor: Theme.of(context)
    //                                           .dialogBackgroundColor
    //                                           .withOpacity(0.5),
    //                                       activeFillColor: Theme.of(context)
    //                                           .dialogBackgroundColor
    //                                           .withOpacity(0.5),
    //                                       activeColor: Colors.white,
    //                                     ),
    //                                     cursorColor: Theme.of(context)
    //                                         .dialogBackgroundColor
    //                                         .withOpacity(0.5),

    //                                     animationDuration:
    //                                         Duration(milliseconds: 300),
    //                                     textStyle: GlobalStyles2.normalStyle
    //                                         .copyWith(
    //                                             fontSize: 25,
    //                                             color: Theme.of(context)
    //                                                 .primaryColorDark),
    //                                     // backgroundColor: Color,
    //                                     enableActiveFill: true,

    //                                     keyboardType: TextInputType.number,
    //                                     boxShadows: [
    //                                       BoxShadow(
    //                                         offset: Offset(0, 1),
    //                                         color: Colors.black12,
    //                                         blurRadius: 10,
    //                                       )
    //                                     ],
    //                                     onCompleted: (v) {
    //                                       print("onCompleted: " + v.toString());
    //                                       // setState(() {
    //                                       //   _code = v;
    //                                       //   print("your code: $_code");
    //                                       // });
    //                                       // if (_code.length == 6) {
    //                                       //   checkInput(context);
    //                                       // }
    //                                       if (v.length == 6) {
    //                                         widget.onConfirm(v, false);
    //                                       }
    //                                     },

    //                                     onChanged: (value) {
    //                                       print(
    //                                           "onChanged: " + value.toString());
    //                                       // setState(() {
    //                                       //   _code = "";
    //                                       //   _code = value;
    //                                       // });
    //                                       // if (!_onEditing) {
    //                                       //   FocusScope.of(context).unfocus();
    //                                       // }
    //                                       // ;
    //                                       if (value.length == 6) {
    //                                         widget.onConfirm(value, false);
    //                                       }
    //                                     },
    //                                     beforeTextPaste: (text) {
    //                                       print("Allowing to paste $text");
    //                                       //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
    //                                       //but you can show anything you want here, like your pop up saying wrong paste format or etc
    //                                       return true;
    //                                     },
    //                                   ),
    //                                 ),

    //                                 // child: Row(
    //                                 //   mainAxisAlignment:
    //                                 //       MainAxisAlignment.spaceBetween,
    //                                 //   children: [
    //                                 //     OtpInput(_oneController, false, (text) {
    //                                 //       setState(() {
    //                                 //         _oneText = text;
    //                                 //       });
    //                                 //     }),
    //                                 //     OtpInput(_twoController, false, (text) {
    //                                 //       setState(() {
    //                                 //         _twoText = text;
    //                                 //       });
    //                                 //     }),
    //                                 //     OtpInput(_threeController, false, (text) {
    //                                 //       setState(() {
    //                                 //         _threeText = text;
    //                                 //       });
    //                                 //     }),
    //                                 //     OtpInput(_fourController, false, (text) {
    //                                 //       setState(() {
    //                                 //         _fourText = text;
    //                                 //       });
    //                                 //     }),
    //                                 //     OtpInput(_fiveController, false, (text) {
    //                                 //       setState(() {
    //                                 //         _fiveText = text;
    //                                 //       });
    //                                 //     }),
    //                                 //     OtpInput(_sixController, false, (text) {
    //                                 //       setState(() {
    //                                 //         _sixText = text;
    //                                 //       });

    //                                 //       widget.onConfirm(
    //                                 //           _oneController.text +
    //                                 //               _twoController.text +
    //                                 //               _threeController.text +
    //                                 //               _fourController.text +
    //                                 //               _fiveController.text +
    //                                 //               text,
    //                                 //           savePin);
    //                                 //     })
    //                                 //   ],
    //                                 // ),
    //                               ),
    //                               BlocBuilder<AdvanceMoneyBloc,
    //                                       AdvanceMoneyState>(
    //                                   bloc: widget.advaceMoneyBloc,
    //                                   builder:
    //                                       (context, AdvanceMoneyState state) {
    //                                     if (state is AdvanceMoneySubmitError) {
    //                                       if (state.retCode == null) {
    //                                         return Text(
    //                                           state.message!,
    //                                           textAlign: TextAlign.left,
    //                                           overflow: TextOverflow.clip,
    //                                           style: GlobalStyles.normalStyle
    //                                               .copyWith(
    //                                                   fontWeight:
    //                                                       FontWeight.w300,
    //                                                   fontSize: textSize,
    //                                                   color: ColorConstants()
    //                                                       .red1MBKE),
    //                                         );
    //                                       } else {
    //                                         return Padding(
    //                                           padding: EdgeInsets.only(top: 10),
    //                                           child: Text(
    //                                             getCodeECS(
    //                                               int.parse(state.retCode!),
    //                                             ),
    //                                             textAlign: TextAlign.left,
    //                                             overflow: TextOverflow.clip,
    //                                             style: GlobalStyles.normalStyle
    //                                                 .copyWith(
    //                                                     fontWeight:
    //                                                         FontWeight.w300,
    //                                                     fontSize: textSize,
    //                                                     color: ColorConstants()
    //                                                         .red1MBKE),
    //                                           ),
    //                                         );
    //                                       }
    //                                     } else
    //                                       return SizedBox();
    //                                   }),
    //                             ] else if (messObject == "chưa") ...[
    //                               LoadIcon(),
    //                             ] else ...[
    //                               Text(
    //                                 LocaleKeys.Pincode.tr(),
    //                                 textAlign: TextAlign.left,
    //                                 overflow: TextOverflow.clip,
    //                                 style: GlobalStyles.normalStyle.copyWith(
    //                                     fontWeight: FontWeight.w500,
    //                                     fontSize: textSize,
    //                                     color: ColorConstants().mainColor),
    //                               ),
    //                               Padding(
    //                                 padding:
    //                                     EdgeInsets.only(left: 10, right: 10),
    //                                 child: Row(
    //                                   children: [
    //                                     Expanded(
    //                                       child: TextField(
    //                                         controller: _staticController,
    //                                         onChanged: (text) {
    //                                           // setState(() {
    //                                           //   _staticText = text;
    //                                           // });
    //                                         },
    //                                         obscureText: isPassword,
    //                                         decoration: InputDecoration(
    //                                           contentPadding: EdgeInsets.all(3),
    //                                           isCollapsed: true,
    //                                           // hintText: '[Some hint text...]',
    //                                           // hintStyle: FlutterFlowTheme.of(context).bodyText2,
    //                                           enabledBorder:
    //                                               UnderlineInputBorder(
    //                                             borderSide: BorderSide(
    //                                               color: Color(0xFF0054C4),
    //                                               width: 1,
    //                                             ),
    //                                             borderRadius:
    //                                                 const BorderRadius.only(
    //                                               topLeft: Radius.circular(4.0),
    //                                               topRight:
    //                                                   Radius.circular(4.0),
    //                                             ),
    //                                           ),
    //                                           focusedBorder:
    //                                               UnderlineInputBorder(
    //                                             borderSide: BorderSide(
    //                                               color: Color(0xFF0054C4),
    //                                               width: 1,
    //                                             ),
    //                                             borderRadius:
    //                                                 const BorderRadius.only(
    //                                               topLeft: Radius.circular(4.0),
    //                                               topRight:
    //                                                   Radius.circular(4.0),
    //                                             ),
    //                                           ),
    //                                           errorBorder: UnderlineInputBorder(
    //                                             borderSide: BorderSide(
    //                                               color: Color(0x00000000),
    //                                               width: 1,
    //                                             ),
    //                                             borderRadius:
    //                                                 const BorderRadius.only(
    //                                               topLeft: Radius.circular(4.0),
    //                                               topRight:
    //                                                   Radius.circular(4.0),
    //                                             ),
    //                                           ),
    //                                           focusedErrorBorder:
    //                                               UnderlineInputBorder(
    //                                             borderSide: BorderSide(
    //                                               color: Color(0xFF0054C4),
    //                                               width: 1,
    //                                             ),
    //                                             borderRadius:
    //                                                 const BorderRadius.only(
    //                                               topLeft: Radius.circular(4.0),
    //                                               topRight:
    //                                                   Radius.circular(4.0),
    //                                             ),
    //                                           ),

    //                                           // suffixIcon: InkWell(
    //                                           //   onTap: () {},
    //                                           //   // .setState(
    //                                           //   //   // () => _model.passwordVisibility = !_model.passwordVisibility,
    //                                           //   // ),
    //                                           //   focusNode: FocusNode(skipTraversal: true),
    //                                           //   child: Icon(
    //                                           //     isPassword
    //                                           //         ? Icons.visibility_outlined
    //                                           //         : Icons.visibility_off_outlined,
    //                                           //     color: Color(0xFF757575),
    //                                           //     size: 22,
    //                                           //   ),
    //                                           // ),
    //                                         ),
    //                                         style: GlobalStyles2.normalStyle
    //                                             .copyWith(
    //                                                 color: Colors.white,
    //                                                 fontSize: textSize),
    //                                       ),
    //                                     ),
    //                                     Text(
    //                                       LocaleKeys.Save_Pin.tr(),
    //                                       style: GlobalStyles2.normalStyle
    //                                           .copyWith(
    //                                               fontSize: 15,
    //                                               color: ColorConstants()
    //                                                   .grey6MBKE),
    //                                     ),
    //                                     SizedBox(
    //                                       width: 5,
    //                                     ),
    //                                     CupertinoSwitch(
    //                                         activeColor:
    //                                             ColorConstants().mainColor,
    //                                         value: savePin,
    //                                         onChanged: (value) {
    //                                           setState(() {
    //                                             savePin = value;
    //                                           });
    //                                           FocusManager.instance.primaryFocus
    //                                               ?.unfocus();
    //                                         }),
    //                                   ],
    //                                 ),
    //                               ),
    //                               BlocBuilder<AdvanceMoneyBloc,
    //                                       AdvanceMoneyState>(
    //                                   bloc: widget.advaceMoneyBloc,
    //                                   builder:
    //                                       (context, AdvanceMoneyState state) {
    //                                     if (state is AdvanceMoneySubmitError) {
    //                                       if (state.retCode == null) {
    //                                         return Text(
    //                                           state.message!,
    //                                           textAlign: TextAlign.left,
    //                                           overflow: TextOverflow.clip,
    //                                           style: GlobalStyles.normalStyle
    //                                               .copyWith(
    //                                                   fontWeight:
    //                                                       FontWeight.w300,
    //                                                   fontSize: textSize,
    //                                                   color: ColorConstants()
    //                                                       .red1MBKE),
    //                                         );
    //                                       } else {
    //                                         return Padding(
    //                                           padding: EdgeInsets.only(top: 10),
    //                                           child: Text(
    //                                             getCodeECS(
    //                                               int.parse(state.retCode!),
    //                                             ),
    //                                             textAlign: TextAlign.left,
    //                                             overflow: TextOverflow.clip,
    //                                             style: GlobalStyles.normalStyle
    //                                                 .copyWith(
    //                                                     fontWeight:
    //                                                         FontWeight.w300,
    //                                                     fontSize: textSize,
    //                                                     color: ColorConstants()
    //                                                         .red1MBKE),
    //                                           ),
    //                                         );
    //                                       }
    //                                     } else
    //                                       return SizedBox();
    //                                   }),
    //                             ],
    //                           ],
    //                         )),
    //                     SizedBox(
    //                       height: 10,
    //                     ),
    //                     Spacer(),
    //                     BlocBuilder<AdvanceMoneyBloc, AdvanceMoneyState>(
    //                         bloc: widget.advaceMoneyBloc,
    //                         builder: (BuildContext context,
    //                             AdvanceMoneyState state) {
    //                           if (state is AdvanceMoneySubmitNewLoading) {
    //                             return Center(
    //                               child: CircularProgressIndicator(
    //                                 color: ColorConstants().mainColor,
    //                               ),
    //                             );
    //                           } else {
    //                             return CustomButton(
    //                                 color: _staticController.text != ""
    //                                     ? ColorConstants().mainColor
    //                                     : ColorConstants()
    //                                         .mainColor
    //                                         .withOpacity(0.4),
    //                                 enable: _staticController.text != ""
    //                                     ? true
    //                                     : false,
    //                                 title: LocaleKeys.Confirm.tr(),
    //                                 function: () {
    //                                   widget.onConfirm(
    //                                       _staticController.text, savePin);
    //                                 });
    //                           }
    //                         })
    //                   ],
    //                 ),
    //               ),
    //             ),
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}
