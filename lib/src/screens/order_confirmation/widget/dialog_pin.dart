import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/order_confirmation/model/order_confirmation_model.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/modules/order_confirm/model/order_confirmation_view_model.dart';
import '../../../widgets/load_icon.dart';

class DialogPin1 extends StatefulWidget {
  String title;
  String contractNo;
  String otpType;
  String accountNo;
  String otpTypeText;
  String pinSave;
  List<OrderConfirmationViewModel> list;
  Function onTabCancel;
 

  DialogPin1({
    super.key,
    required this.title,
    required this.contractNo,
    required this.otpType,
    required this.accountNo,
    required this.otpTypeText,
    required this.pinSave,
    required this.list,
    required this.onTabCancel, 
  });

  @override
  State<DialogPin1> createState() => _SuccessAlertState();
}

class _SuccessAlertState extends State<DialogPin1>
    with SingleTickerProviderStateMixin {
  late OrderConfirmBloc orderConfirmBloc;
  late AnimationController controller;
  late Animation<double> scaleAnimation;
  bool isPassword = true;
  bool isLoading = false;
  bool isPnNotNull = false;
  bool savePin = false;
  String error = "";
  @override
  void initState() {
    super.initState();
    orderConfirmBloc = OrderConfirmController().orderConfirmBloc;
    controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    scaleAnimation =
        CurvedAnimation(parent: controller, curve: Curves.elasticInOut);
    if (widget.pinSave.length > 0) {
      savePin = true;
      isPnNotNull = true;
      textEditingController.text = widget.pinSave;
    }
    controller.addListener(() {
      setState(() {});
    });

    controller.forward();
  }

  List<String> listStatusAdvance = [
    LocaleKeys.all.tr(), //""
    LocaleKeys.Buy.tr(), //"B"
    LocaleKeys.Sell.tr(), //S
    LocaleKeys.Sell_pledge.tr(), //3
    LocaleKeys.cancel_buy.tr(), //4
    LocaleKeys.cancel_sale.tr(), //5
    LocaleKeys.edit_buy.tr(), //6
    LocaleKeys.edit_sell.tr() //7
  ];

  int getStringSide(String side) {
    print("widget.selectStatus: " + side.toString());
    switch (side) {
      case "":
        return 0;
      case "B":
        return 1;
      case "S":
        return 2;
      case "3":
        return 3;
      case "4":
        return 4;
      case "5":
        return 5;
      case "6":
        return 6;
      case "7":
        return 7;
      default:
        return 0;
    }
  }

  TextEditingController textEditingController = new TextEditingController();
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
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          BlocListener<OrderConfirmBloc, OrderConfirmState>(
                            bloc: orderConfirmBloc,
                            listener: (BuildContext context,
                                OrderConfirmState state) {
                              print("OrderConfirmState: " + state.toString());
                              if (state is OrderConfirmInitial) {
                                setState(() {
                                  isLoading = false;
                                });
                              }
                              if (state is OrderConfirmSignOrderListDone) {
                                setState(() {
                                  error = "";
                                  // isLoading = true;

                                  widget.contractNo = state.contractNo;
                                });

                                // setState(() {
                                //   listOrderConfirmationHistory = getListOrderConfimationHistory(
                                //       state.orderConfirmHistoryResponse);
                                //   orderConfirmHistoryResponse = state.orderConfirmHistoryResponse;
                                //   fromDate = state.fromDate;
                                //   toDate = state.toDate;
                                // });
                              }
                              if (state is OrderConfirmLoading) {
                                setState(() {
                                  isLoading = true;
                                });

                                // setState(() {
                                //   listOrderConfirmationHistory = getListOrderConfimationHistory(
                                //       state.orderConfirmHistoryResponse);
                                //   orderConfirmHistoryResponse = state.orderConfirmHistoryResponse;
                                //   fromDate = state.fromDate;
                                //   toDate = state.toDate;
                                // });
                              }
                              if (state is OrderConfirmCodeError) {
                                setState(() {
                                  // Navigator.pop(context);
                                  // widget.function();
                                  if (state.retCode == null) {
                                    error =
                                        getCodeECS(int.parse(state.message!));
                                  } else {
                                    error = getCodeECS(
                                      int.parse(state.retCode!),
                                    );
                                  }
                                });
                                orderConfirmBloc.emit(OrderConfirmInitial());
                              }
                              
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                if (widget.list.length == 1) ...[
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        LocaleKeys.transaction_type.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: ColorConstants().grey15MBKE,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                      Text(
                                        listStatusAdvance[getStringSide(
                                                widget.list[0].side)]
                                            .toUpperCase(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: widget.list[0].colorSide,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        LocaleKeys.constituents.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: ColorConstants().grey15MBKE,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                      Text(
                                        widget.list[0].symbol,
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: ColorConstants().white1MBKE,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        LocaleKeys.price.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: ColorConstants().grey15MBKE,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                      Text(
                                        widget.list[0].price
                                            .convertDoubleNumberUS(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: ColorConstants().white1MBKE,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        LocaleKeys.volume.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: ColorConstants().grey15MBKE,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                      Text(
                                        widget.list[0].volumn.convertNumberUS(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: ColorConstants().white1MBKE,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        LocaleKeys.Transaction_date.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: ColorConstants().grey15MBKE,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                      Text(
                                        convertDateDateTime(
                                            widget.list[0].date),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: titleSize,
                                            color: ColorConstants().white1MBKE,
                                            fontWeight: FontWeight.w400),
                                        // softWrap: true,
                                        // maxLines: 2,
                                      ),
                                    ],
                                  ),
                                ] else ...[
                                  SizedBox(
                                    width: double.infinity,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          LocaleKeys
                                              .number_of_confirmation_orders
                                              .tr(),
                                          style: GlobalStyles2.boldStyle
                                              .copyWith(
                                                  fontSize: textSize,
                                                  color: ColorConstants()
                                                      .mainColor,
                                                  fontWeight: FontWeight.w400),
                                          // softWrap: true,
                                          // maxLines: 2,
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        SizedBox(
                                          width: double.infinity,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                widget.list.length
                                                    .convertNumberUS(),
                                                style: GlobalStyles2.boldStyle
                                                    .copyWith(
                                                        fontSize: 20,
                                                        color: ColorConstants()
                                                            .white1MBKE,
                                                        fontWeight:
                                                            FontWeight.w600),
                                                // softWrap: true,
                                                // maxLines: 2,
                                              ),
                                              Text(
                                                LocaleKeys.command
                                                    .tr()
                                                    .toLowerCase(),
                                                style: GlobalStyles2.boldStyle
                                                    .copyWith(
                                                        fontSize: textSize,
                                                        color: ColorConstants()
                                                            .white1MBKE,
                                                        fontWeight:
                                                            FontWeight.w400),
                                                // softWrap: true,
                                                // maxLines: 2,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                                SizedBox(
                                  height: 10,
                                ),
                                if (isLoading == true ||
                                    widget.contractNo == "") ...[
                                  Center(
                                    child: LoadIcon(),
                                  ),
                                ] else ...[
                                  Text(
                                    LocaleKeys.code1.tr() +
                                        widget.otpTypeText +
                                        LocaleKeys.code2.tr(),
                                    style: GlobalStyles2.boldStyle.copyWith(
                                        fontSize: textSize,
                                        fontStyle: FontStyle.italic,
                                        color: ColorConstants().mainColor,
                                        fontWeight: FontWeight.w400),
                                    softWrap: true,
                                    maxLines: 2,
                                    textAlign: TextAlign.start,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    children: [
                                      // Text(
                                      //   "PIN",
                                      //   style: GlobalStyles.normalStyle.copyWith(
                                      //       fontSize: 14, color: ColorConstants().grey1MBKE),
                                      // ),
                                      Expanded(
                                        child: SizedBox(
                                          // width: GetSize().getWidth(context) / 2,
                                          child: TextFormField(
                                            controller: textEditingController,
                                            // autofocus: true,
                                            // obscureText: true,
                                            // textAlign: TextAlign.end,
                                            keyboardType:
                                                widget.otpTypeText == "PINCODE"
                                                    ? null
                                                    : TextInputType.number,
                                            onChanged: (value) {
                                              if (value == "") {
                                                setState(() {
                                                  isPnNotNull = false;
                                                });
                                              } else {
                                                setState(() {
                                                  isPnNotNull = true;
                                                });
                                              }
                                            },
                                            obscureText: isPassword,
                                            decoration: InputDecoration(
                                              contentPadding:
                                                  EdgeInsets.all(10),
                                              isCollapsed: true,
                                              // hintText: LocaleKeys.Pincode.tr(),
                                              labelStyle:
                                                  GlobalStyles.normalStyle,
                                              hintStyle: GlobalStyles.boldStyle
                                                  .copyWith(
                                                      color: ColorConstants()
                                                          .grey1MBKE,
                                                      fontSize: 12),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Colors.white,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Colors.white,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              suffixIcon: InkWell(
                                                onTap: () => setState(
                                                  () =>
                                                      isPassword = !isPassword,
                                                ),
                                                focusNode: FocusNode(
                                                    skipTraversal: true),
                                                child: Icon(
                                                  isPassword
                                                      ? Icons
                                                          .visibility_off_outlined
                                                      : Icons
                                                          .visibility_outlined,
                                                  color: Color(0xFF757575),
                                                  size: 22,
                                                ),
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

                                            style: GlobalStyles.boldStyle
                                                .copyWith(
                                                    color: ColorConstants()
                                                        .white1MBKE,
                                                    fontSize: 14),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Row(
                                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            LocaleKeys.Save_Pin.tr(),
                                            style: GlobalStyles.normalStyle
                                                .copyWith(
                                                    fontSize: 14,
                                                    color: ColorConstants()
                                                        .white1MBKE),
                                          ),
                                          SizedBox(
                                            width: 5,
                                          ),
                                          CupertinoSwitch(
                                              activeColor:
                                                  ColorConstants().mainColor,
                                              value: savePin,
                                              onChanged: (value) {
                                                setState(() {
                                                  savePin = value;
                                                });
                                                FocusManager
                                                    .instance.primaryFocus
                                                    ?.unfocus();
                                              }),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  if (error != "") ...[
                                    SizedBox(
                                      width: double.infinity,
                                      child: Text(
                                        error,
                                        style: GlobalStyles2.boldStyle.copyWith(
                                            fontSize: textSize,
                                            color: ColorConstants().red1MBKE,
                                            fontWeight: FontWeight.w400),
                                        softWrap: true,
                                        maxLines: 2,
                                        textAlign: TextAlign.start,
                                      ),
                                    ),
                                  ]
                                ]
                              ],
                            ),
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
                                      orderConfirmBloc
                                          .emit(OrderConfirmInitial());
                                      widget.onTabCancel();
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
                                  child: isLoading
                                      ? SizedBox(
                                          height: 50,
                                          width: 40,
                                          child: Center(
                                            child: CircularProgressIndicator(
                                              color: ColorConstants().mainColor,
                                            ),
                                          ))
                                      : GestureDetector(
                                          onTap: isPnNotNull == false
                                              ? null
                                              : () {
                                                  // ;    widget.function();
                                                  //    orderConfirmBloc.emit(
                                                  //         OrderConfirmCodeDone(
                                                  //             countItem: widget
                                                  //                 .list.length))
                                                  if (pinCodeCondition(
                                                          textEditingController
                                                              .text) ==
                                                      true) {
                                                    print(
                                                        "textEditingController.text: " +
                                                            textEditingController
                                                                .text);
                                                    orderConfirmBloc.add(
                                                        OrderConfirmCode(
                                                            countItem: widget
                                                                .list.length,
                                                            accountNo: widget
                                                                .accountNo,
                                                            confirmCode:
                                                                textEditingController
                                                                    .text,
                                                            contractNo: widget
                                                                .contractNo,
                                                            otpType:
                                                                widget.otpType,
                                                            savePin: savePin,
                                                            isBVSC: true));
                                                  }
                                                },
                                          child: Container(
                                            alignment: Alignment.center,
                                            height: 50,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              color: isPnNotNull == false
                                                  ? ColorConstants()
                                                      .mainColor
                                                      .withOpacity(0.3)
                                                  : ColorConstants().mainColor,
                                            ),
                                            child: Text(
                                              LocaleKeys.Confirm.tr(),
                                              style: GlobalStyles2.boldStyle
                                                  .copyWith(
                                                fontSize: textSize - 1,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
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
  }

  bool pinCodeCondition(String pinCode) {
    if (pinCode == "") {
      setState(() {
        error = LocaleKeys.ECS507.tr();
      });
      return false;
    } else if (pinCode.length < 6) {
      setState(() {
        error = LocaleKeys.ECI059.tr();
      });
      return false;
    } else {
      setState(() {
        error = "";
      });
      return true;
    }
  }
}
