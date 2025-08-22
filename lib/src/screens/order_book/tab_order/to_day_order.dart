import 'package:flutter/material.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/order_book/widget/customButtonList.dart';
import 'package:msvn/src/screens/order_book/widget/order_book_data_grid.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/dialog/dialog_cicurl.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:shared/modules/order_book/bloc/order_book/order_book_bloc_public.dart';
import 'package:shared/modules/order_book/model/order_book_model.dart';

class ToDayOrderBook extends StatefulWidget {
  OrderBookBloc orderBookBloc;
  int indexSelect;
  ToDayOrderBook(
      {super.key, required this.orderBookBloc, required this.indexSelect});

  @override
  State<ToDayOrderBook> createState() => _ToDayOrderBookState();
}

class _ToDayOrderBookState extends State<ToDayOrderBook> {
  List<ItemList> itemList = [];
  @override
  void initState() {
    // TODO: implement initState
    print("subAccoutList[widget.indexSelect].accountNo!: " +
        subAccoutList[widget.indexSelect].accountNo!);
    // widget.orderBookBloc.add(GetToDayBookOrder(
    //     accountNo: subAccoutList[widget.indexSelect].accountNo!,
    //     isCancelled: false,
    //     isCancelling: false,
    //     isMatched: false,
    //     isPending: false,
    //     isRejected: false,
    //     isSemiMatched: false));
    super.initState();
  }

  OrderBookResponse orderBookResponse = new OrderBookResponse();

  @override
  Widget build(BuildContext context) {
    print("changeType " + subAccoutList[widget.indexSelect].accountNo!);
    return Column(children: [
      Padding(
        padding: const EdgeInsets.only(left: 10.0, right: 10.0),
        child: CustomButtonList(
            changeType: (index) {
              switch (index) {
                case 0:
                  widget.orderBookBloc.add(GetToDayBookOrder(
                      accountNo: subAccoutList[widget.indexSelect].accountNo!,
                      isCancelled: false,
                      isCancelling: false,
                      isMatched: false,
                      isPending: false,
                      isRejected: false,
                      isSemiMatched: false));
                  break;
                case 1:
                  {
                    print("case 1");
                    widget.orderBookBloc.add(GetToDayBookOrder(
                        accountNo: subAccoutList[widget.indexSelect].accountNo!,
                        isCancelled: false,
                        isCancelling: false,
                        isMatched: false,
                        isPending: true,
                        isRejected: false,
                        isSemiMatched: false));
                  }

                  break;
                case 2:
                  widget.orderBookBloc.add(GetToDayBookOrder(
                      accountNo: subAccoutList[widget.indexSelect].accountNo!,
                      isCancelled: false,
                      isCancelling: false,
                      isMatched: true,
                      isPending: false,
                      isRejected: false,
                      isSemiMatched: false));
                  break;
                case 3:
                  widget.orderBookBloc.add(GetToDayBookOrder(
                      accountNo: subAccoutList[widget.indexSelect].accountNo!,
                      isCancelled: true,
                      isCancelling: true,
                      isMatched: false,
                      isPending: false,
                      isRejected: false,
                      isSemiMatched: false));
                  break;
                case 4:
                  widget.orderBookBloc.add(GetToDayBookOrder(
                      accountNo: subAccoutList[widget.indexSelect].accountNo!,
                      isCancelled: false,
                      isCancelling: false,
                      isMatched: false,
                      isPending: false,
                      isRejected: true,
                      isSemiMatched: false));
                  break;
                default:
              }
            },
            textIndex2: LocaleKeys.matched.tr()),
      ),
      Expanded(
        child: BlocListener<OrderBookBloc, OrderBookState>(
            bloc: widget.orderBookBloc,
            listener: (context, state) {
              print("GetOrderBookDone: " + state.toString());
              if (state is OrderBookExpiredSessionId) {
                AuthenticationBloc authenticationBloc =
                    AuthenticationBlocController().authenticationBloc;
                ShowToarCustom().showError("Hết hạn đăng nhập");
                authenticationBloc.add(AuthenticationLogOut());
                Navigator.pushNamedAndRemoveUntil(
                    context, '/auth', (route) => false);
              }
              if (state is CancelOrderBookDone) {
                print("GetOrderBookDone CancelOrderBookDone");
                ShowToarCustom().showDone("Đã gửi lệnh huỷ");
                widget.orderBookBloc.add(GetToDayBookOrder(
                    accountNo: subAccoutList[widget.indexSelect].accountNo!,
                    isCancelled: false,
                    isCancelling: false,
                    isMatched: false,
                    isPending: false,
                    isRejected: false,
                    isSemiMatched: false));
                Navigator.pop(context);
              }
              if (state is OrderBookInitial) {}
              if (state is GetOrderBookDone) {
                Navigator.pop(context);
                List<ItemList> list = state.orderBookResponse.result!.itemList!;
                itemList = [];
                for (int i = 0; i < list.length; i++)
                  if (list[i].changeStatus != 1 && list[i].changeStatus != 0) {
                    itemList.add(list[i]);
                  }
                setState(() {
                  orderBookResponse = state.orderBookResponse;
                  itemList;
                });
                print("GetOrderBookDone" + itemList.length.toString());
                widget.orderBookBloc.emit(OrderBookInitial());
              }
              if (state is CancelOrderBookError) {
                if (state.code != null) {
                  ShowToarCustom().showError(
                      "Error: " + getCodeECS(int.parse(state.code ?? "1")));
                } else {
                  ShowToarCustom()
                      .showError("Error: " + state.message.toString());
                }

                widget.orderBookBloc.add(GetToDayBookOrder(
                    accountNo: subAccoutList[widget.indexSelect].accountNo!,
                    isCancelled: false,
                    isCancelling: false,
                    isMatched: false,
                    isPending: false,
                    isRejected: false,
                    isSemiMatched: false));
              }
              if (state is OrderBookLoading) {
                dialogCircular(context);
              }
              // if(state is)
            },
            child: Stack(
              children: [
                if (orderBookResponse.retCode.toString() == "1") ...[
                  Center(
                      child: Text(
                    "Không có dữ liệu",
                    style: GlobalStyles.normalStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  ))
                ],
                OrderBookDataGrid(
                  itemList: itemList,
                  indexSelect: widget.indexSelect,
                  orderBookBloc: widget.orderBookBloc,
                ),
              ],
            )),
      )
    ]);
  }
}
