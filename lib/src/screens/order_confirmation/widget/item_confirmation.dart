import 'dart:async';

import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/order_confirmation/model/order_confirmation_model.dart';
import 'package:msvn/src/screens/order_confirmation/widget/checkbox_custom.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/modules/order_confirm/bloc/screen_interaction/screen_interaction_bloc.dart';
import 'package:shared/modules/order_confirm/bloc/screen_interaction/screen_interaction_state.dart';
import 'package:shared/modules/order_confirm/model/order_confirmation_view_model.dart';

class ItemConfirmation extends StatefulWidget {
  Function()? onTap;
  Function() res; //sự kiện reset scrolling trong list
  bool resetScroll; // reset về vị trí ban đầu
  Function(OrderConfirmationViewModel) onConfirm; // sự kiện khi bấm xác nhận
  Function(bool) onCheck; // sự kiện checkbox
  OrderConfirmationViewModel
      orderConfirmationModel; // thông tin 1 model trong list
  bool selectCommand; // hiển thị nút check box
  ScreenInteractionBloc screenInteractionBloc;
  bool isChooseCommand;
  bool isTopLine;
  bool initCheck;
  bool selectAll;
  int index;
  ItemConfirmation(
      {super.key,
      required this.onTap,
      required this.res,
      required this.onConfirm,
      required this.orderConfirmationModel,
      required this.selectCommand,
      required this.screenInteractionBloc,
      required this.resetScroll,
      required this.onCheck,
      required this.isTopLine,
      required this.initCheck,
      required this.selectAll,
      required this.index,
      this.isChooseCommand = true});

  @override
  State<ItemConfirmation> createState() => _ItemConfirmationState();
}

class _ItemConfirmationState extends State<ItemConfirmation> {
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
  List<OrderConfirmationViewModel> _listCheck = [];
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

  ScrollController scrollController = new ScrollController();
  bool ischeck = false;
  bool scrolling = false;
  int indexSelect = -1;
  int indexScroll = -1;
  double heightWidget = 80;
  List<String> listCheck = [];
  double startPixcel = 0;
  @override
  void initState() {
    // TODO: implement initState

    // checkValue(_listCheck);
    super.initState();
    // scrollController.addListener(() {
    //   print('scrolling');
    // });
    // scrollController.position.isScrollingNotifier.addListener(() {
    //   if (!scrollController.position.isScrollingNotifier.value) {
    //     print('scroll is stopped');
    //   } else {
    //     print('scroll is started');
    //   }
    // });
    // // scrollController.addListener(() {
    //   if (scrollController.position.pixels == 0 ||
    //       scrollController.position.pixels ==
    //           scrollController.position.maxScrollExtent) {
    //     setState(() {
    //       scrolling = false;
    //     });
    //   }
    //   //scroll đến vị trí cuối khi scroll sang phải
    //   if (scrollController.position.maxScrollExtent -
    //               scrollController.position.pixels >
    //           scrollController.position.maxScrollExtent / 2 &&
    //       scrollController.position.pixels != 0 &&
    //       scrolling == false) {
    //     // widget.res();
    //     setState(() {
    //       scrolling = true;
    //     });
    // widget.screenInteractionBloc.emit(ScreenInteractionInitial());
    // widget.screenInteractionBloc
    //     .emit(ScreenInteractionScrollDone(index: widget.index));
    //     // scrollController.animateTo(scrollController.position.maxScrollExtent,
    //     //     duration: Duration(milliseconds: 500), curve: Curves.ease);
    //   }
    //   //scroll đến vị trí đầu khi scroll sang trái
    //   else if (scrollController.position.maxScrollExtent -
    //               scrollController.position.pixels <
    //           scrollController.position.maxScrollExtent / 2 &&
    //       scrollController.position.pixels !=
    //           scrollController.position.maxScrollExtent &&
    //       scrolling == false) {
    //     setState(() {
    //       scrolling = true;
    //     });
    //     scrollController.animateTo(0,
    //         duration: Duration(milliseconds: 100), curve: Curves.ease);
    // widget.screenInteractionBloc.emit(ScreenInteractionInitial());
    // widget.screenInteractionBloc
    //     .emit(ScreenInteractionScrollDone(index: -1));
    //   }

    //   // if (indexScroll == widget.index) {
    //   //   scrollController.animateTo(scrollController.position.maxScrollExtent,
    //   //       duration: Duration(milliseconds: 500), curve: Curves.ease);
    //   // } else {
    //   //   scrollController.animateTo(0,
    //   //       duration: Duration(milliseconds: 500), curve: Curves.ease);
    //   // }
    // });

    scrollController.addListener(_scrollListener);
  }

  _scrollListener() {
    scrollController.position.isScrollingNotifier.addListener(() {
      if (!scrollController.position.isScrollingNotifier.value) {
        if (startPixcel == 0) {
          print('scroll is started 0');
          widget.screenInteractionBloc.emit(ScreenInteractionInitial());
          widget.screenInteractionBloc
              .emit(ScreenInteractionScrollDone(index: widget.index));
        } else if (startPixcel == scrollController.position.maxScrollExtent) {
          // if (widget.index == indexSelect) {
          //   widget.screenInteractionBloc.emit(ScreenInteractionInitial());
          //   widget.screenInteractionBloc
          //       .emit(ScreenInteractionScrollDone(index: -1));
          // }
        } else {
          print('scroll is started ' +
              scrollController.position.pixels.toString());
        }
        print(
            'scroll is stopped ' + scrollController.position.pixels.toString());
      } else {
        startPixcel = scrollController.position.pixels;
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ischeck = widget.initCheck;
    //nếu resetScoll true thì trả về vị trí đầu
    print("widget.selectAll check: " + widget.selectAll.toString());
    if (widget.selectAll) {
      ischeck = true;
    }
    if (widget.selectCommand == false) {
      ischeck = false;
    }
    if (widget.selectCommand == true) {
      heightWidget = 80;
    }
    // if (widget.resetScroll ||
    //     widget.selectCommand ||
    //     indexSelect == widget.index) {
    //   scrollController.animateTo(0,
    //       duration: Duration(milliseconds: 100), curve: Curves.ease);
    // }
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: BlocListener<ScreenInteractionBloc, ScreenInteractionState>(
        bloc: widget.screenInteractionBloc,
        listener: (BuildContext context, ScreenInteractionState state) {
          print("ScreenInteractionState: " + state.toString());
          if (state is ScreenInteractionShowDetailItemDone) {
            if (state.index == widget.index && widget.selectCommand == false) {
              scrollController.jumpTo(
                0,
              );
            }
            setState(() {
              indexSelect = state.index;
            });
          }
          // if (state is ScreenInteractionCheckDone) {
          //   setState(() {
          //     _listCheck = state.list;-
          //     ischeck = checkValue(state.list);
          //     print("check value: " +
          //         widget.index.toString() +
          //         " " +
          //         checkValue(state.list).toString());
          //   });
          // }
          if (state is ScreenInteractionScrollDone) {
            print("sate index: " + state.index.toString());

            if (state.index == widget.index) {
              scrollController.animateTo(
                  scrollController.position.maxScrollExtent,
                  duration: Duration(milliseconds: 100),
                  curve: Curves.ease);
            } else {
              scrollController.animateTo(0,
                  duration: Duration(milliseconds: 100), curve: Curves.ease);
            }

            indexSelect = state.index;
          }
        },
        child:
            //  AnimatedSizeAndFade(
            //   fadeDuration: const Duration(milliseconds: 300),
            //   sizeDuration: const Duration(milliseconds: 300),
            //   child: indexSelect == widget.index && widget.selectCommand == false
            //       ? Container(
            //           width: GetSize().getWidth(context) + 100,
            //           decoration: BoxDecoration(
            //             border: Border(
            //               top: widget.isTopLine
            //                   ? BorderSide(
            //                       width: 0.5,
            //                       color: ColorConstants().mainColor,
            //                     )
            //                   : BorderSide.none,
            //               bottom: BorderSide(
            //                 width: 0.5,
            //                 color: ColorConstants().mainColor,
            //               ),
            //             ),
            //           ),
            //           height: 145,
            //           child: ListView(
            //             physics: widget.isChooseCommand
            //                 ? widget.selectCommand == true
            //                     ? NeverScrollableScrollPhysics()
            //                     : null
            //                 : NeverScrollableScrollPhysics(),
            //             controller: scrollController,
            //             scrollDirection: Axis.horizontal,
            //             children: [
            //               // Thông tin lệnh
            //               SizedBox(
            //                   width: GetSize().getWidth(context) - 48,
            //                   child: widget.selectCommand
            //                       ? SizedBox(
            //                           height: double.infinity,
            //                           // width: GetSize().getWidth(context) - 48,
            //                           child: CheckboxCustom(
            //                             value: ischeck,
            //                             onCheck: (value) {
            //                               widget.onCheck(value);
            //                             },
            //                             childTitle: orderDetail(),
            //                           ),
            //                         )
            //                       : orderDetail()),
            //               // Container(
            //               //   color: ColorConstants().mainColor,
            //               //   width: 100,
            //               //   height: 0.3,
            //               // ),

            //               SizedBox(
            //                 width: 10,
            //               ),
            //               //nút xác nhậm
            //               SizedBox(
            //                 width: 110,
            //                 child: Column(
            //                   children: [
            //                     Expanded(
            //                       child: GestureDetector(
            //                         onTap: () {
            //                           widget.onConfirm(
            //                               widget.orderConfirmationModel);
            //                         },
            //                         child: Container(
            //                           height: double.infinity,
            //                           // width: 150,
            //                           decoration: BoxDecoration(
            //                             color: ColorConstants().mainColor,
            //                             // borderRadius: BorderRadius.circular(14),
            //                           ),
            //                           child: Center(
            //                             child: Text(
            //                               LocaleKeys.Confirm.tr(),
            //                               style: GlobalStyles.boldStyle.copyWith(
            //                                   fontSize: 17,
            //                                   fontWeight: FontWeight.w600,
            //                                   color: Colors.white),
            //                             ),
            //                           ),
            //                         ),
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //               )
            //             ],
            //           ),
            //         )
            //       :
            Container(
                width: GetSize().getWidth(context) + 100,
                decoration: BoxDecoration(
                  border: Border(
                    top: widget.isTopLine
                        ? BorderSide(
                            width: 0.5,
                            color: ColorConstants().mainColor,
                          )
                        : BorderSide.none,
                    bottom: BorderSide(
                      width: 0.5,
                      color: ColorConstants().mainColor,
                    ),
                  ),
                ),
                child: widget.selectCommand
                    ? CheckboxCustom(
                        value: ischeck,
                        onCheck: (value) {
                          widget.onCheck(value);
                        },
                        childTitle: orderDetail(),
                      )
                    : orderDetail()),
        // ),
      ),
    );
  }

  Widget orderDetail() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: widget.selectCommand == false
                ? () {
                    if (indexSelect == widget.index) {
                      widget.screenInteractionBloc
                          .emit(ScreenInteractionInitial());
                      widget.screenInteractionBloc
                          .emit(ScreenInteractionShowDetailItemDone(index: -1));
                    } else {
                      widget.screenInteractionBloc
                          .emit(ScreenInteractionInitial());
                      widget.screenInteractionBloc.emit(
                          ScreenInteractionShowDetailItemDone(
                              index: widget.index));
                    }
                  }
                : null,
            child: Container(
              child: Column(children: [
                Container(
                  height: indexSelect == widget.index &&
                          widget.selectCommand == false
                      ? 54
                      : 64,
                  width: indexSelect == widget.index &&
                          widget.selectCommand == false
                      ? GetSize().getWidth(context)
                      : GetSize().getWidth(context) + 110,
                  child: ListView(
                    physics: indexSelect == widget.index &&
                            widget.selectCommand == false
                        ? NeverScrollableScrollPhysics()
                        : null,
                    controller: scrollController,
                    scrollDirection: Axis.horizontal,
                    children: [
                      // Thông tin lệnh
                      SizedBox(
                        width: GetSize().getWidth(context) - 40,
                        child: Column(
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            // mã chứng khoán và loại lệnh
                            Row(
                              children: [
                                Text(
                                  widget.orderConfirmationModel.symbol + " ",
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: appBarSize,
                                      color: ColorConstants().white1MBKE),
                                ),
                                Text(
                                  listStatusAdvance[getStringSide(
                                          widget.orderConfirmationModel.side)]
                                      .toUpperCase(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: appBarSize,
                                      color: widget
                                          .orderConfirmationModel.colorSide),
                                ),
                              ],
                            ),
                            // SizedBox(
                            //   height: 15,
                            // ),
                            SizedBox(
                              height: 5,
                            ),
                            Row(
                              children: [
                                //ngày tạo lệnh
                                Text(
                                  convertDateDateTime(
                                      widget.orderConfirmationModel.date),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().grey6MBKE),
                                ),
                                Spacer(),
                                // giá trị
                                Row(
                                  children: [
                                    Text(
                                      LocaleKeys.Order.tr() + ":",
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().grey6MBKE),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      widget.orderConfirmationModel.volumn
                                              .convertNumberUS() +
                                          "x" +
                                          widget.orderConfirmationModel.price
                                              .convertDoubleNumberUS(),
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().white1MBKE),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            indexSelect == widget.index &&
                                    widget.selectCommand == false
                                ? SizedBox(
                                    height: 0,
                                  )
                                : SizedBox(
                                    height: 10,
                                  )
                          ],
                        ),
                      ),

                      SizedBox(
                        width: 10,
                      ),
                      //nút xác nhậm
                      SizedBox(
                        width: 110,
                        child: Column(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  widget
                                      .onConfirm(widget.orderConfirmationModel);
                                },
                                child: Container(
                                  // width: 150,
                                  decoration: BoxDecoration(
                                    color: ColorConstants().mainColor,
                                    // borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Center(
                                    child: Text(
                                      LocaleKeys.Confirm.tr(),
                                      style: GlobalStyles.boldStyle.copyWith(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),

                // nếu xem thêm chị tiết lệnh

                AnimatedSizeAndFade(
                  fadeDuration: const Duration(milliseconds: 300),
                  sizeDuration: const Duration(milliseconds: 300),
                  fadeOutCurve: Curves.linear,
                  alignment: Alignment.bottomCenter,
                  child: indexSelect == widget.index &&
                          widget.selectCommand == false
                      ? Container(
                          key: ValueKey("first"),
                          child: Column(children: [
                            SizedBox(
                              height: 5,
                            ),
                            // KL khớp
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LocaleKeys.Root_Order_ID.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().grey6MBKE),
                                ),
                                Text(
                                  widget.orderConfirmationModel.id.toString(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().white1MBKE),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            //Giá trị khớp
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LocaleKeys.channel.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().grey6MBKE),
                                ),
                                Text(
                                  widget.orderConfirmationModel.channel,
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().white1MBKE),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            //Phí/thuế ban CK
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LocaleKeys.market.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().grey6MBKE),
                                ),
                                Text(
                                  serchWithMarket(widget
                                              .orderConfirmationModel.market) ==
                                          null
                                      ? ""
                                      : serchWithMarket(widget
                                              .orderConfirmationModel.market)!
                                          .marketName,
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().white1MBKE),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            )
                          ]),
                        )
                      : Container(
                          key: ValueKey("second"),
                          height: 0,
                        ),
                )
              ]),
            ),
          ),
        ),
      ],
    );
  }

  bool checkValue(List<OrderConfirmationViewModel> list) {
    print("-----------------checkValue--------------------");
    for (int i = 0; i < list.length; i++) {
      print(i.toString() + ". ");
      print("list[i]: " +
          list[i].toString() +
          " orderConfirmationModel.id: " +
          widget.orderConfirmationModel.id);
      if (list[i] == widget.orderConfirmationModel) {
        return true;
      }
      ;
    }
    print("-----------------end--------------------");
    return false;
  }
}

void doNothing(BuildContext context) {
  print("duyyyy");
}
