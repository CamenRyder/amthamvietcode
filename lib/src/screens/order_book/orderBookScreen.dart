import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/order_book/tab_order/night_order.dart';
import 'package:msvn/src/screens/order_book/tab_order/to_day_order.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:shared/modules/order_book/bloc/order_book/order_book_bloc_public.dart';
import 'package:shared/modules/order_book/model/order_book_model.dart';

class OrderBookScreen extends StatefulWidget {
  int? tabIndex;
  OrderBookScreen({super.key, this.tabIndex});

  @override
  State<OrderBookScreen> createState() => _OrderBookScreenState();
}

class _OrderBookScreenState extends State<OrderBookScreen>
    with TickerProviderStateMixin {
  late OrderBookBloc orderBookBloc;
  late TabController tabController;
  List<ItemList> itemList = [];
  late int indexSelect;
  @override
  void initState() {
    // TODO: implement initState

    for (int i = 0; i < subAccoutList.length; i++) {
      if (subAccoutList[i].accountNo == selectAccout) {
        setState(() {
          indexSelect = i;
        });
      } else {
        setState(() {
          indexSelect = 0;
        });
      }
      tabController = TabController(initialIndex: 0, length: 2, vsync: this);
    }
    super.initState();
    orderBookBloc = OrderBookController().oderBookBloc;
    orderBookBloc.add(GetToDayBookOrder(
        accountNo: selectAccout,
        isCancelled: false,
        isCancelling: false,
        isMatched: false,
        isPending: false,
        isRejected: false,
        isSemiMatched: false));
    tabController.addListener(() {
      if (tabController.index == 0) {
        orderBookBloc.add(
          GetToDayBookOrder(
              accountNo: subAccoutList[indexSelect].accountNo.toString(),
              isCancelled: false,
              isCancelling: false,
              isMatched: false,
              isPending: false,
              isRejected: false,
              isSemiMatched: false),
        );
      } else {
        orderBookBloc.add(GetNightBookOrder(
            accountNo: subAccoutList[indexSelect].accountNo ?? selectAccout,
            isWaiting: true,
            isSent: true,
            isCancelled: true,
            isRejected: true));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: widget.tabIndex ?? 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              AutoSizeText(
                LocaleKeys.orderBook.tr(),
                maxFontSize: 25,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants.white1MBKED),
              ),
              SizedBox(
                width: 16,
              ),
              SizedBox(
                  width: GetSize().getWidth(context) / 4,
                  child: ChangeAccout(
                    spaceBetween: false,
                    onChange: ((i) {
                      orderBookBloc.emit(OrderBookInitial());
                      setState(() {
                        indexSelect = i;
                      });
                      orderBookBloc.add(
                        GetToDayBookOrder(
                            accountNo: subAccoutList[i].accountNo.toString(),
                            isCancelled: false,
                            isCancelling: false,
                            isMatched: false,
                            isPending: false,
                            isRejected: false,
                            isSemiMatched: false),
                      );
                      orderBookBloc.add(GetNightBookOrder(
                          accountNo: subAccoutList[i].accountNo ?? selectAccout,
                          isWaiting: true,
                          isSent: true,
                          isCancelled: true,
                          isRejected: true));
                    }),
                    showMenuButton: () {
                      // orderBookBloc.emit(OrderBookInitial());
                    },
                  ))
            ],
          ),
          // actions: [
          //   Checkbox(
          //     checkColor: ColorConstants().white1MBKE,
          //     activeColor: ColorConstants().yellow2MBKE,
          //     value: isChecked,
          //     onChanged: (bool? value) {
          //       setState(() {
          //         isChecked = value!;
          //       });
          //     },
          //   ),
          //   Padding(
          //     padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
          //     child: Center(
          //       child: AutoSizeText(
          //         LocaleKeys.total.tr(),
          //         maxFontSize: 18,
          //         minFontSize: 16,
          //         style: GlobalStyles.boldStyle.copyWith(
          //           color: ColorConstants.white1MBKED,
          //         ),
          //       ),
          //     ),
          //   ),
          // ],
          bottom: TabBar(
            enableFeedback: false,
            indicatorColor: Color(0xFFFECF00),
            isScrollable: true,
            onTap: (index) {
              print(index);
              if (index == 0) {
                orderBookBloc.emit(OrderBookInitial());
                orderBookBloc.add(GetToDayBookOrder(
                    accountNo: subAccoutList[indexSelect].accountNo!,
                    isCancelled: false,
                    isCancelling: false,
                    isMatched: false,
                    isPending: false,
                    isRejected: false,
                    isSemiMatched: false));
              } else {
                orderBookBloc.emit(OrderBookInitial());
                orderBookBloc.add(GetNightBookOrder(
                    accountNo:
                        subAccoutList[indexSelect].accountNo ?? selectAccout,
                    isWaiting: true,
                    isSent: true,
                    isCancelled: true,
                    isRejected: true));
              }
            },
            padding:
                EdgeInsets.only(right: GetSize().getWidth(context) * 1 / 3),
            indicatorSize: TabBarIndicatorSize.label,
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 3.0, color: Color(0xFFFECF00)),
              insets: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            ),
            labelStyle: GlobalStyles.boldStyle.copyWith(
              fontSize: 14,
            ),
            labelColor: Color(0xFFFECF00),
            unselectedLabelColor: ColorConstants.grey6MBKED,
            tabs: <Widget>[
              Tab(
                text: LocaleKeys.today_Orders.tr(),
              ),
              Tab(
                text: LocaleKeys.night_Orders.tr(),
              ),
            ],
          ),
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TabBarView(
            children: <Widget>[
              ToDayOrderBook(
                indexSelect: indexSelect,
                orderBookBloc: orderBookBloc,
              ),
              NightOrderBook(
                orderBookBloc: orderBookBloc,
                indexSelect: indexSelect,
              )
            ],
          ),
        ),
      ),
    );
  }
}
