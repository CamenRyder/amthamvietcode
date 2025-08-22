import 'package:flutter/material.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/order_book/widget/customButtonList.dart';
import 'package:msvn/src/screens/order_book/widget/night_order_book.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/order_book/bloc/order_book/order_book_bloc_public.dart';
import 'package:shared/modules/order_book/model/night_order_info_model.dart';

import '../../../widgets/change_account.dart';

class NightOrderBook extends StatefulWidget {
  OrderBookBloc orderBookBloc;
  int indexSelect;
  NightOrderBook(
      {super.key, required this.orderBookBloc, required this.indexSelect});

  @override
  State<NightOrderBook> createState() => _NightOrderBookState();
}

class _NightOrderBookState extends State<NightOrderBook> {
  List<NightOrderInfoItem>? itemList = [];
  NightOrderInfoResponse nightOrderInfoResponse = new NightOrderInfoResponse();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // ignore: invalid_use_of_visible_for_testing_member
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 10.0),
          child: CustomButtonList(
              changeType: (index) {
                switch (index) {
                  case 0:
                    widget.orderBookBloc.add(GetNightBookOrder(
                        accountNo:
                            subAccoutList[widget.indexSelect].accountNo ??
                                selectAccout,
                        isWaiting: true,
                        isSent: true,
                        isCancelled: true,
                        isRejected: true));

                    break;
                  case 1:
                    widget.orderBookBloc.add(GetNightBookOrder(
                        accountNo:
                            subAccoutList[widget.indexSelect].accountNo ??
                                selectAccout,
                        isWaiting: true,
                        isSent: false,
                        isCancelled: false,
                        isRejected: false));

                    break;
                  case 2:
                    widget.orderBookBloc.add(GetNightBookOrder(
                        accountNo:
                            subAccoutList[widget.indexSelect].accountNo ??
                                selectAccout,
                        isWaiting: false,
                        isSent: true,
                        isCancelled: false,
                        isRejected: false));

                    break;
                  case 3:
                    widget.orderBookBloc.add(GetNightBookOrder(
                        accountNo:
                            subAccoutList[widget.indexSelect].accountNo ??
                                selectAccout,
                        isWaiting: false,
                        isSent: false,
                        isCancelled: true,
                        isRejected: false));

                    break;
                  case 4:
                    widget.orderBookBloc.add(GetNightBookOrder(
                        accountNo:
                            subAccoutList[widget.indexSelect].accountNo ??
                                selectAccout,
                        isWaiting: false,
                        isSent: false,
                        isCancelled: false,
                        isRejected: true));

                    break;
                  default:
                }
              },
              textIndex2: LocaleKeys.transferred.tr()),
        ),
        Expanded(
          child: BlocListener<OrderBookBloc, OrderBookState>(
            bloc: widget.orderBookBloc,
            listener: (context, state) {
              if (state is OrderBookExpiredSessionId) {
                AuthenticationBloc authenticationBloc =
                    AuthenticationBlocController().authenticationBloc;
                ShowToarCustom().showError("Hết hạn đăng nhập");
                authenticationBloc.add(AuthenticationLogOut());
                Navigator.pushNamedAndRemoveUntil(
                    context, '/auth', (route) => false);
              }
              if (state is CancelOrderBookDone) {
                ShowToarCustom().showDone("Đã gửi lệnh huỷ");
                widget.orderBookBloc.add(GetToDayBookOrder(
                    accountNo: selectAccout,
                    isCancelled: false,
                    isCancelling: false,
                    isMatched: false,
                    isPending: false,
                    isRejected: false,
                    isSemiMatched: false));
                Navigator.pop(context);
              }
              if (state is CancelOrderBookError) {
                print("GetOrderBookDone CancelOrderBookError");
                if (state.code != null) {
                  ShowToarCustom().showError(
                      "Error: " + getCodeECS(int.parse(state.code ?? "1")));
                } else {
                  ShowToarCustom()
                      .showError("Error: " + state.message.toString());
                }

                widget.orderBookBloc.add(GetToDayBookOrder(
                    accountNo: selectAccout,
                    isCancelled: false,
                    isCancelling: false,
                    isMatched: false,
                    isPending: false,
                    isRejected: false,
                    isSemiMatched: false));
              }
              if (state is GetOrderBookError) {
                try {
                  ShowToarCustom().showError(
                      "Error: " + getCodeECS(int.parse(state.message)));
                } catch (e) {
                  ShowToarCustom().showError("Error: " + state.message);
                }
              }
              if (state is CancelOrderBeforeDayBookDone) {
                ShowToarCustom().showDone("Đã gửi lệnh huỷ");
                widget.orderBookBloc.add(GetNightBookOrder(
                    accountNo: subAccoutList[widget.indexSelect].accountNo ??
                        selectAccout,
                    isWaiting: true,
                    isSent: true,
                    isCancelled: true,
                    isRejected: true));
                Navigator.pop(context);
              }
            },
            child: BlocListener<OrderBookBloc, OrderBookState>(
              bloc: widget.orderBookBloc,
              listener: (context, state) {
                if (state is OrderBookExpiredSessionId) {
                  AuthenticationBloc authenticationBloc =
                      AuthenticationBlocController().authenticationBloc;
                  ShowToarCustom().showError("Hết hạn đăng nhập");
                  authenticationBloc.add(AuthenticationLogOut());
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/auth', (route) => false);
                }
                if (state is CancelOrderBookDone) {
                  ShowToarCustom().showDone("Đã gửi lệnh huỷ");
                  widget.orderBookBloc.add(GetToDayBookOrder(
                      accountNo: selectAccout,
                      isCancelled: false,
                      isCancelling: false,
                      isMatched: false,
                      isPending: false,
                      isRejected: false,
                      isSemiMatched: false));
                  Navigator.pop(context);
                }
                if (state is OrderBookInitial) {}
                if (state is GetNightOrderBookDone) {
                  itemList = [];
                  setState(() {
                    itemList = state.nightOrderInfoResponse.result!.itemList!;
                    nightOrderInfoResponse = state.nightOrderInfoResponse;
                  });

                  widget.orderBookBloc.emit(OrderBookInitial());
                }
                if (state is CancelOrderBookError) {
                  print("GetOrderBookDone CancelOrderBookError");
                  if (state.code != null) {
                    ShowToarCustom().showError(
                        "Error: " + getCodeECS(int.parse(state.code ?? "1")));
                  } else {
                    ShowToarCustom()
                        .showError("Error: " + state.message.toString());
                  }
                  widget.orderBookBloc.add(GetToDayBookOrder(
                      accountNo: selectAccout,
                      isCancelled: false,
                      isCancelling: false,
                      isMatched: false,
                      isPending: false,
                      isRejected: false,
                      isSemiMatched: false));
                }
                // if(state is)
              },
              child: Stack(
                children: [
                  if (nightOrderInfoResponse.retCode.toString() == "1") ...[
                    Center(
                        child: Text(
                      "Không có dữ liệu",
                      style: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    ))
                  ],
                  NightOrderBookDataGrid(
                    itemList: itemList!,
                    orderBookBloc: widget.orderBookBloc,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
