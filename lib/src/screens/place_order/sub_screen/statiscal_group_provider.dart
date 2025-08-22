import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/enums/webTrandingStatus.dart';
import 'package:msvn/src/screens/place_order/model/group_order_model.dart';
import 'package:msvn/src/screens/place_order/sub_screen/statistical_group_order.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:shared/modules/order_book/bloc/order_book/order_book_bloc_public.dart';
import 'package:shared/modules/order_book/model/to_day_new_list_order_moldel.dart';

class StatiscalGroupProvider extends StatefulWidget {
  OrderBookBloc orderBookBloc;
  String stockSymbol;
  StockOrderType? stockOrderType;
  MARKET_STATUS marketStatus;

  num price;
  num volume;
  String accountNo;
  String market;
  MarketModel orderTypes;
  num indexType;
  num? stepPrice;
  num? stepVolume;
  num volumeOrder;
  num totalVolume;
  num value;
  List<GroupOrderModel> listGroupOrderModel;
  StatiscalGroupProvider(
      {super.key,
      required this.orderBookBloc,
      required this.stockSymbol,
      this.stockOrderType,
      required this.marketStatus,
      required this.price,
      required this.volume,
      required this.accountNo,
      required this.market,
      required this.orderTypes,
      required this.indexType,
      this.stepPrice,
      this.stepVolume,
      required this.volumeOrder,
      required this.value,
      required this.totalVolume,
      required this.listGroupOrderModel});

  @override
  State<StatiscalGroupProvider> createState() => _StatiscalGroupProviderState();
}

class _StatiscalGroupProviderState extends State<StatiscalGroupProvider> {
  ToDayNewListOrderResponse? toDayNewListOrderResponse;
  @override
  Widget build(BuildContext context) {
    return BlocListener<OrderBookBloc, OrderBookState>(
      bloc: widget.orderBookBloc,
      listener: (BuildContext context, OrderBookState state) {
        if (state is NO_NewOrderListDone) {
          Navigator.pop(context);
          // ShowToarCustom().showDone("Đã hoàn thành");
          showErrorDialog(context, "Thanh2 cong6", () {
            Navigator.pop(context);
          });
          widget.orderBookBloc.emit(NewOrderInitial());
        } else if (state is NewOrderListDone) {
          // Navigator.pop(context);
          // ShowToarCustom().showDone("Đã hoàn thành");
          // showErrorDialog(context, "Thanh2 cong6", () {
          //   Navigator.pop(context);
          // });

          setState(() {
            toDayNewListOrderResponse = state.toDayNewListOrderResponse;
          });

          widget.orderBookBloc.emit(NewOrderInitial());
        }
      },
      child: StatisticalGroupOrder(
        toDayNewListOrderResponse: toDayNewListOrderResponse,
        stockSymbol: widget.stockSymbol,
        orderBookBloc: widget.orderBookBloc,
        stockOrderType: widget.stockOrderType,
        marketStatus: widget.marketStatus,
        price: widget.price,
        volume: widget.volume,
        accountNo: widget.accountNo,
        market: widget.market,
        orderTypes: widget.orderTypes,
        indexType: widget.indexType,
        stepPrice: widget.stepPrice,
        stepVolume: widget.stepVolume,
        volumeOrder: widget.volumeOrder,
        totalVolume: widget.totalVolume,
        value: widget.value,
        listGroupOrderModel: widget.listGroupOrderModel,
      ),
    );
  }
}
