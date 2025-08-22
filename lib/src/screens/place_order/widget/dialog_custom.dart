import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/config/switch_authentication_type.dart';
import 'package:msvn/src/enums/authentication_type.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/dialog/dialog_cicurl.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_close.dart';
import 'package:shared/modules/user_information/bloc/user_information/user_information_bloc_public.dart';
import 'package:shared/modules/user_information/models/user_information_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> placeOrderDoneDialog(
    BuildContext context,
    String accountNo,
    String idStock,
    double price,
    double vol,
    StockOrderType? stockOrderType,
    Function()? onTapOrderBook,
    Function()? onTapContinue,
    Function()? onCloseTap) async {
  String place(StockOrderType stockOrderType) {
    if (stockOrderType == StockOrderType.BUY ||
        stockOrderType == StockOrderType.REPAIRBUY) {
      return LocaleKeys.Buy.tr() + " +";
    } else {
      return LocaleKeys.Sell.tr() + " +";
    }
  }

  return showDialog<void>(
    context: context, useSafeArea: false,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return Container(
        margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
        child: AlertDialog(
          insetPadding: EdgeInsets.zero,
          contentPadding: EdgeInsets.zero,
          backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          titlePadding: EdgeInsets.zero,
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          title: Container(
            color: ColorConstants.grey1MBKED.withOpacity(0.2),
            height: 40,
            child: Center(
              child: Text(
                LocaleKeys.notification.tr(),
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().yellow2MBKE, fontSize: 16),
              ),
            ),
          ),

          //  Column(
          //   children: [
          //     Container(
          //       child: Text(
          //         LocaleKeys.notification.tr(),
          //         style: GlobalStyles.boldStyle
          //             .copyWith(color: ColorConstants().yellow2MBKE),
          //       ),decoration: BoxDecoration(
          //   color: ColorConstants().green2MBKE.withOpacity(1),
          //   borderRadius: BorderRadius.circular(5),
          // ),
          //     ),
          //     SizedBox(
          //       height: 10,
          //     )
          //   ],
          // ),

          content: SizedBox(
            // height: GetSize().getHeight(context) * 1 / 4,
            // width: GetSize().getWidth(context),
            child: Padding(
              padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
              child: Text(
                LocaleKeys.please_see_the_command.tr(),
                textAlign: TextAlign.center,
                style: GlobalStyles.boldStyle
                    .copyWith(fontSize: 14, color: ColorConstants().grey1MBKE),
              ),
            ),
          ),
          actions: <Widget>[
            InkWell(
              onTap: onTapOrderBook,
              child: Container(
                // width: double.infinity,
                height: 40,
                child: Center(
                    child: Text(LocaleKeys.orderBook.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14))),
                decoration: BoxDecoration(
                  // color: ColorConstants().yellow2MBKE.withOpacity(1),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),

            if (stockOrderType == StockOrderType.REPAIRBUY ||
                stockOrderType == StockOrderType.REPAIRSELL)
              ...[]
            else ...[
              InkWell(
                onTap: onTapContinue,
                child: Container(
                  // width: double.infinity,
                  height: 40,
                  child: Center(
                      child: Text(place(stockOrderType!),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 14))),
                  decoration: BoxDecoration(
                    // color: ColorConstants().green1MBKE.withOpacity(1),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              InkWell(
                onTap: onCloseTap,
                child: Container(
                  // width: double.infinity,
                  height: 40,
                  child: Center(
                      child: Text(LocaleKeys.close.tr(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().red1MBKE, fontSize: 14))),
                  decoration: BoxDecoration(
                    // color: ColorConstants().red1MBKE.withOpacity(1),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ],

            // Container(
            //   height: 1,
            //   width: double.infinity,
            //   color: ColorConstants.yellow2MBKED,
            // ),
            // Container(
            //   height: 1,
            //   width: double.infinity,
            //   color: ColorConstants.yellow2MBKED,
            // ),
            // Container(
            //   height: 1,
            //   width: double.infinity,
            //   color: ColorConstants.yellow2MBKED,
            // ),
          ],
        ),
      );
    },
  );
}

Future<void> showErrorDialog(
    BuildContext context, String error, Function()? onTap) async {
  AuthenticationBloc authenticationBloc =
      AuthenticationBlocController().authenticationBloc;
  TextEditingController textEditingController = new TextEditingController();
  try {
    int codeError = int.parse(error);
    String a = getCodeECS(int.parse(error));
    return showDialog<void>(
      context: context, useSafeArea: false,
      // barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.fromLTRB(20, 0, 20, 0),
          contentPadding: EdgeInsets.zero,
          titlePadding: EdgeInsets.zero,
          backgroundColor: Color(0xFF171E26),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          title: Container(
            height: 40,
            color: ColorConstants.grey1MBKED.withOpacity(0.2),
            child: Center(
              // padding: const EdgeInsets.only(left: 20),
              child: Text(
                "Error",
                textAlign: TextAlign.center,
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().yellow2MBKE, fontSize: 16),
              ),
            ),
          ),
          content: SizedBox(
            height: GetSize().getHeight(context) * 1 / 5,
            width: GetSize().getWidth(context),
            child: Padding(
                padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: ColorConstants().red1MBKE,
                      size: 50,
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          a,
                          textAlign: TextAlign.center,
                          style: GlobalStyles.boldStyle.copyWith(
                              fontSize: 14, color: ColorConstants().grey1MBKE),
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          actions: <Widget>[
            // Container(
            //   height: 1,
            //   width: double.infinity,
            //   color: ColorConstants.yellow2MBKED,
            // ),
            Container(
              height: 1,
              color: ColorConstants().red1MBKE,
            ),
            InkWell(
              onTap: () {
                if (codeError == 9 ||
                    codeError == 1038 ||
                    codeError == 30 ||
                    codeError == 37) {
                  authenticationBloc.add(AuthenticationLogOut());
                  Future.delayed(const Duration(milliseconds: 50), () {
                    Navigator.pushNamedAndRemoveUntil(
                        context, '/auth', (route) => false);
                  });
                } else if (onTap == null) {
                  Navigator.pop(context);
                } else {
                  onTap();
                }
              },
              child: Container(
                // width: double.infinity,
                height: 40,
                child: Center(
                    child: Text(LocaleKeys.close.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().red1MBKE, fontSize: 14))),
                decoration: BoxDecoration(
                  // color: ColorConstants().red1MBKE.withOpacity(1),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            // Container(
            //   height: 1,
            //   width: double.infinity,
            //   color: ColorConstants.yellow2MBKED,
            // ),
            // Container(
            //   height: 1,
            //   width: double.infinity,
            //   color: ColorConstants.yellow2MBKED,
            // ),
          ],
        );
      },
    );
  } catch (e) {
    return showDialog<void>(
      context: context, useSafeArea: false,
      // barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.fromLTRB(20, 0, 20, 0),
          contentPadding: EdgeInsets.zero,
          titlePadding: EdgeInsets.zero,
          backgroundColor: Color(0xFF171E26),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          title: Container(
            height: 40,
            color: ColorConstants.grey1MBKED.withOpacity(0.2),
            child: Center(
              // padding: const EdgeInsets.only(left: 20),
              child: Text(
                "Error",
                textAlign: TextAlign.center,
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().yellow2MBKE, fontSize: 16),
              ),
            ),
          ),
          content: SizedBox(
            height: GetSize().getHeight(context) * 1 / 5,
            width: GetSize().getWidth(context),
            child: Padding(
                padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: ColorConstants().red1MBKE,
                      size: 50,
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          error,
                          textAlign: TextAlign.center,
                          style: GlobalStyles.boldStyle.copyWith(
                              fontSize: 14, color: ColorConstants().grey1MBKE),
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          actions: <Widget>[
            // Container(
            //   height: 1,
            //   width: double.infinity,
            //   color: ColorConstants.yellow2MBKED,
            // ),
            Container(
              height: 1,
              color: ColorConstants().red1MBKE,
            ),
            InkWell(
              onTap: onTap == null
                  ? () {
                      Navigator.pop(context);
                    }
                  : () {
                      onTap();
                    },
              child: Container(
                // width: double.infinity,
                height: 40,
                child: Center(
                    child: Text(LocaleKeys.close.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().red1MBKE, fontSize: 14))),
                decoration: BoxDecoration(
                  // color: ColorConstants().red1MBKE.withOpacity(1),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            // Container(
            //   height: 1,
            //   width: double.infinity,
            //   color: ColorConstants.yellow2MBKED,
            // ),
            // Container(
            //   height: 1,
            //   width: double.infinity,
            //   color: ColorConstants.yellow2MBKED,
            // ),
          ],
        );
      },
    );
  }
}

Future<void> showDialogImportPin(
    BuildContext context,
    StockOrderType? index,
    String accountNo,
    String idStock,
    double price,
    double vol,
    // MARKET_STATUS marketStatus,
    String conPrice,
    Function(String pin, bool savePin)? ontap) async {
  return showDialog<void>(
      context: context,
      useSafeArea: false,
      // barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return PinDialog(
          index: index,
          // marketStatus: marketStatus,
          accountNo: accountNo,
          idStock: idStock,
          price: price,
          vol: vol,
          conPrice: conPrice,
          ontap: ontap,
        );
      });
}

class PinDialog extends StatefulWidget {
  StockOrderType? index;
  String accountNo;
  String idStock;
  double price;
  double vol;
  // MARKET_STATUS marketStatus;
  String conPrice;
  Function(String pin, bool savePin)? ontap;
  PinDialog(
      {super.key,
      this.index,
      required this.accountNo,
      required this.idStock,
      required this.price,
      // required this.marketStatus,
      required this.vol,
      this.ontap,
      required this.conPrice});

  @override
  State<PinDialog> createState() => _PinDialogState();
}

class _PinDialogState extends State<PinDialog> {
  @override
  late Widget styleButtton;
  late UserInformationBloc userInformationBloc;
  UserInformationItem? userInformationItem = null;
  void initState() {
    // TODO: implement initState
    userInformationBloc = UserInformationController().userInformationBloc;
    userInformationBloc.add(GetUserInformation(isBVSC: false));
    if (widget.index == StockOrderType.BUY) {
      styleButtton = Container(
        // width: double.infinity,
        height: 40,
        child: Center(
            child: Text(LocaleKeys.Confirm.tr(),
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE))),
        decoration: BoxDecoration(
          color: ColorConstants().green2MBKE.withOpacity(1),
          borderRadius: BorderRadius.circular(5),
        ),
      );
    } else if (widget.index == StockOrderType.SELL) {
      styleButtton = Container(
        // width: double.infinity,
        height: 40,
        child: Center(
            child: Text(LocaleKeys.Confirm.tr(),
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE))),
        decoration: BoxDecoration(
          color: ColorConstants().red1MBKE.withOpacity(1),
          borderRadius: BorderRadius.circular(5),
        ),
      );
    } else {
      styleButtton = Container(
        // width: double.infinity,
        height: 40,
        child: Center(
            child: Text(LocaleKeys.Confirm.tr(),
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE))),
        decoration: BoxDecoration(
          color: ColorConstants().yellow2MBKE.withOpacity(1),
          borderRadius: BorderRadius.circular(5),
        ),
      );
    }
    _getPin();
    super.initState();
  }

  _getPin() async {
    final SharedPreferences sharedPreferences = await prefs;

    String text = sharedPreferences.getString('PIN') ?? "";

    if (text != "" && text != null) {
      setState(() {
        savePin = true;
        textEditingController.text = text;
      });
    } else {
      setState(() {
        textEditingController.text = text;
      });
    }
  }

  TextEditingController textEditingController = new TextEditingController();
  bool savePin = false;
  AuthenticationType typeConfirm = AuthenticationType.STATIC_PIN;
  String authenTransactionId = "";
  String getOrderType(StockOrderType type) {
    if (type == StockOrderType.SELL) {
      return LocaleKeys.SELL.tr();
    } else if (type == StockOrderType.BUY) {
      return LocaleKeys.BUY.tr();
    } else if (type == StockOrderType.REPAIRBUY) {
      return LocaleKeys.BUY.tr();
    } else if (type == StockOrderType.REPAIRSELL) {
      return LocaleKeys.SELL.tr();
    } else {
      return LocaleKeys.BUY.tr();
    }
  }

  String changePrice(String conPrice, String price) {
    if (conPrice == "LO") {
      return price.toString() + " ${LocaleKeys.VND.tr()}";
    } else {
      return conPrice;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UserInformationBloc, UserInformationState>(
      bloc: userInformationBloc,
      listener: (BuildContext context, UserInformationState state) {
        print("UserInformationState: " + state.toString());

        if (state is UserInformationGetDone) {
          Navigator.pop(context);
          setState(() {
            typeConfirm =
                getAuthenticationType(state.resolutiones.result!.authType ?? 0);
          });
          if (typeConfirm == AuthenticationType.DYNAMIC_PIN ||
              typeConfirm == AuthenticationType.DYNAMIC_PIN) {
            userInformationBloc.add(UserInformationGetValidateAuthen(
              accountNo: widget.accountNo,
            ));
          }
          userInformationBloc.emit(UserInformationInitial());
          // currentUserData.inforUser[0].au
        }
        if (state is UserInformationError) {
          Navigator.pop(context);
          if (state.retcode == null) {
            showErrorDialog(context, getCodeECS(int.parse(state.message!)), () {
              // userInformationBloc.emit(UserInformationInitial());
              Navigator.pop(context);
            });
          } else {
            showErrorDialog(context, getCodeECS(int.parse(state.retcode!)), () {
              // userInformationBloc.emit(UserInformationInitial());
              Navigator.pop(context);
            });
          }
          userInformationBloc.emit(UserInformationInitial());
        }
        if (state is UserInformationLoading) {
          dialogCircular(context);
          // Timer(const Duration(milliseconds: 5000), () {
          //   Navigator.pop(context);
          // });
        }
        if (state is UserInformationGetValidateAuthenDone) {
          setState(() {
            authenTransactionId = state.authenTransactionID;
          });
          Navigator.pop(context);
          userInformationBloc.emit(UserInformationInitial());
          // userInformationBloc.add(GetUserInformation());
        }
      },
      child: Container(
        height: 50,
        margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
        child: AlertDialog(
          insetPadding: EdgeInsets.zero,
          titlePadding: EdgeInsets.zero,
          contentPadding: EdgeInsets.zero,
          backgroundColor: Color(0xFF171E26),
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          title: Container(
            height: 40,
            color: ColorConstants.grey1MBKED.withOpacity(0.2),
            child: Center(
              child: Text(
                LocaleKeys.order_confirmation.tr() +
                    " - " +
                    getOrderType(widget.index!),
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().yellow2MBKE, fontSize: 16),
              ),
            ),
          ),
          content: SizedBox(
            height: GetSize().getHeight(context) * 1 / 4,
            width: GetSize().getWidth(context),
            child: Padding(
              padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LocaleKeys.account_No.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        widget.accountNo ?? "-",
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      )
                    ],
                  ),
                  // SizedBox(
                  //   height: 8,
                  // ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text(
                  //       LocaleKeys.fullName.tr(),
                  //       style: GlobalStyles.boldStyle.copyWith(
                  //           fontSize: 14, color: ColorConstants().grey1MBKE),
                  //     ),
                  //     Expanded(
                  //       child: Text(
                  //         widget.subAccountItem.customerName ?? "-",
                  //         overflow: TextOverflow.clip,
                  //         textAlign: TextAlign.end,
                  //         style: GlobalStyles.boldStyle.copyWith(
                  //             color: ColorConstants().white1MBKE, fontSize: 14),
                  //       ),
                  //     )
                  //   ],
                  // ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LocaleKeys.order_Type.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        getOrderType(widget.index!),
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      )
                    ],
                  ),

                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text(
                  //       LocaleKeys.price_Type.tr(),
                  //       style: GlobalStyles.boldStyle.copyWith(
                  //           fontSize: 14, color: ColorConstants().grey1MBKE),
                  //     ),
                  //     Text(
                  //       widget.conPrice,
                  //       style: GlobalStyles.boldStyle.copyWith(
                  //           color: ColorConstants().white1MBKE, fontSize: 14),
                  //     )
                  //   ],
                  // ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LocaleKeys.stock_Symbol.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        widget.idStock,
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().yellow1MBKE, fontSize: 14),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LocaleKeys.volume.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        nf.format(widget.vol),
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${LocaleKeys.price.tr()} (x1000)",
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        changePrice(widget.conPrice,
                            widget.price.convertDoubleNumber()),
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LocaleKeys.amount.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        nf.format((widget.price * widget.vol * 1000)) +
                            " ${LocaleKeys.VND.tr()}",
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: <Widget>[
            selectTexField(),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 30, right: 30),
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          // width: double.infinity,
                          height: 40,
                          child: Center(
                              child: Text(LocaleKeys.Back.tr(),
                                  style: GlobalStyles.boldStyle.copyWith(
                                      color: ColorConstants().black1MBKE))),
                          decoration: BoxDecoration(
                            color: ColorConstants().grey7MBKE.withOpacity(1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      )),
                ),
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 30, right: 30),
                      child: InkWell(
                          onTap: () {
                            if (textEditingController.text == "") {
                              showErrorDialog(context, LocaleKeys.ECI422.tr(),
                                  () {
                                Navigator.pop(context);
                              });
                            } else {
                              widget.ontap!(
                                  textEditingController.text, savePin);
                            }
                          },
                          child: styleButtton)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  selectTexField() {
    switch (typeConfirm) {
      case AuthenticationType.STATIC_PIN:
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 30,
                right: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "PIN",
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  SizedBox(
                    width: GetSize().getWidth(context) / 2,
                    child: TextFormField(
                      controller: textEditingController,
                      // autofocus: true,
                      obscureText: true,
                      // textAlign: TextAlign.end,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(10),
                        isCollapsed: true,
                        hintText: LocaleKeys.Pincode.tr(),
                        labelStyle: GlobalStyles.normalStyle,
                        hintStyle: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().grey1MBKE, fontSize: 12),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.white,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.white,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        // errorBorder: OutlineInputBorder(
                        //   borderSide: BorderSide(
                        //     color: Color(0x00000000),
                        //     width: 2,
                        //   ),
                        //   borderRadius: BorderRadius.circular(2),
                        // ),
                        // focusedErrorBorder: OutlineInputBorder(
                        //   borderSide: BorderSide(
                        //     color: Color(0x00000000),
                        //     width: 2,
                        //   ),
                        //   borderRadius: BorderRadius.circular(2),
                        // ),
                        // // filled: true,
                      ),

                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 30,
                right: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.Save_Pin.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  SizedBox(
                    // width: GetSize().getWidth(context) / 2,
                    child: FlutterSwitch(
                      toggleColor: ColorConstants().white1MBKE,
                      activeColor: ColorConstants().yellow1MBKE,
                      inactiveColor: ColorConstants().grey4MBKE,
                      width: 60.0,
                      height: 35.0,
                      valueFontSize: 25.0,
                      toggleSize: 20.0,
                      value: savePin,
                      borderRadius: 30.0,
                      padding: 8.0,
                      showOnOff: false,
                      onToggle: (val) {
                        setState(() {
                          savePin = val;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        );

      // case 2:
      //   break;
      case AuthenticationType.DYNAMIC_PIN:
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 30,
                right: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.dynamic_PIN.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  SizedBox(
                    width: GetSize().getWidth(context) / 2,
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: textEditingController,
                            // autofocus: true,
                            obscureText: true,
                            // textAlign: TextAlign.end,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.all(10),
                              isCollapsed: true,
                              hintText: LocaleKeys.Pincode.tr(),
                              labelStyle: GlobalStyles.normalStyle,
                              hintStyle: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().grey1MBKE,
                                  fontSize: 12),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              // errorBorder: OutlineInputBorder(
                              //   borderSide: BorderSide(
                              //     color: Color(0x00000000),
                              //     width: 2,
                              //   ),
                              //   borderRadius: BorderRadius.circular(2),
                              // ),
                              // focusedErrorBorder: OutlineInputBorder(
                              //   borderSide: BorderSide(
                              //     color: Color(0x00000000),
                              //     width: 2,
                              //   ),
                              //   borderRadius: BorderRadius.circular(2),
                              // ),
                              // // filled: true,
                            ),

                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: 14),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            userInformationBloc
                                .add(UserInformationGetValidateAuthen(
                              accountNo: widget.accountNo,
                            ));
                          },
                          child: Icon(
                            Icons.refresh,
                            size: 30,
                            color: ColorConstants().grey6MBKE,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
          ],
        );
      case AuthenticationType.OTP:
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 30,
                right: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "OTP",
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  SizedBox(
                    width: GetSize().getWidth(context) / 2,
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: textEditingController,
                            // autofocus: true,
                            obscureText: true,
                            // textAlign: TextAlign.end,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.all(10),
                              isCollapsed: true,
                              hintText: LocaleKeys.Pincode.tr(),
                              labelStyle: GlobalStyles.normalStyle,
                              hintStyle: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().grey1MBKE,
                                  fontSize: 12),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              // errorBorder: OutlineInputBorder(
                              //   borderSide: BorderSide(
                              //     color: Color(0x00000000),
                              //     width: 2,
                              //   ),
                              //   borderRadius: BorderRadius.circular(2),
                              // ),
                              // focusedErrorBorder: OutlineInputBorder(
                              //   borderSide: BorderSide(
                              //     color: Color(0x00000000),
                              //     width: 2,
                              //   ),
                              //   borderRadius: BorderRadius.circular(2),
                              // ),
                              // // filled: true,
                            ),

                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: 14),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            userInformationBloc
                                .add(UserInformationGetValidateAuthen(
                              accountNo: widget.accountNo,
                            ));
                          },
                          child: Icon(
                            Icons.refresh,
                            size: 30,
                            color: ColorConstants().grey6MBKE,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
          ],
        );

      default:
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 30,
                right: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "PIN",
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  SizedBox(
                    width: GetSize().getWidth(context) / 2,
                    child: TextFormField(
                      controller: textEditingController,
                      // autofocus: true,
                      obscureText: true,
                      // textAlign: TextAlign.end,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(10),
                        isCollapsed: true,
                        hintText: LocaleKeys.Pincode.tr(),
                        labelStyle: GlobalStyles.normalStyle,
                        hintStyle: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().grey1MBKE, fontSize: 12),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.white,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.white,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        // errorBorder: OutlineInputBorder(
                        //   borderSide: BorderSide(
                        //     color: Color(0x00000000),
                        //     width: 2,
                        //   ),
                        //   borderRadius: BorderRadius.circular(2),
                        // ),
                        // focusedErrorBorder: OutlineInputBorder(
                        //   borderSide: BorderSide(
                        //     color: Color(0x00000000),
                        //     width: 2,
                        //   ),
                        //   borderRadius: BorderRadius.circular(2),
                        // ),
                        // // filled: true,
                      ),

                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 30,
                right: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.Save_Pin.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  SizedBox(
                    // width: GetSize().getWidth(context) / 2,
                    child: FlutterSwitch(
                      toggleColor: ColorConstants().white1MBKE,
                      activeColor: ColorConstants().yellow1MBKE,
                      inactiveColor: ColorConstants().grey4MBKE,
                      width: 60.0,
                      height: 35.0,
                      valueFontSize: 25.0,
                      toggleSize: 20.0,
                      value: savePin,
                      borderRadius: 30.0,
                      padding: 8.0,
                      showOnOff: false,
                      onToggle: (val) {
                        setState(() {
                          savePin = val;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
    }
  }
}

enum SingingCharacter { email, sms }
// StockOrderType? index,
