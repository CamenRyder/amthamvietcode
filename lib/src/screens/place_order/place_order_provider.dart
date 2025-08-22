// ignore_for_file: must_be_immutable, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/navigator_screen.dart';
import 'package:msvn/src/screens/place_order/place_order_screen.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';
import 'package:shared/modules/place_order/model/cash_balance_model.dart';
import 'package:shared/modules/place_order/model/stock_ballance_model.dart';
import 'package:shared/modules/place_order/model/stock_information_model.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

import 'test_new_textFiled.dart';

// import 'test_new_textFiled.dart';

class PlaceOrderProvider extends StatefulWidget {
  String? stockSymbol;
  String? accountNo;
  StockOrderType? stockOrderType;
  String? orderType;
  double priorClose;
  double? volumn;
  int? id;
  String? market;
  PlaceOrderProvider(
      {super.key,
      this.stockSymbol,
      this.stockOrderType = StockOrderType.BUY,
      this.volumn,
      this.id,
      this.orderType,
      this.market,
      this.accountNo,
      required this.priorClose});

  @override
  State<PlaceOrderProvider> createState() => _PlaceOrderProviderState();
}

class _PlaceOrderProviderState extends State<PlaceOrderProvider> {
  late PlaceOrderBloc placeOrderBloc;
  CashBalanceRespone? cashBalanceRespone;
  StockInformationResponse? stockInformationResponse;
  PriceboardItemModel? priceboardItemModel;
  StockBalanceResponse? stockBalanceResponse;
  int selectOrder = 0;
  @override
  void initState() {
    // TODO: implement initState
    placeOrderBloc = PlaceOrderController().placeOrderBloc;
    placeOrderBloc.add(PlaceOrderGetAll(
        symbol: widget.stockSymbol ?? "",
        accountNo: widget.accountNo ?? selectAccout,
        price: widget.priorClose / 1000));
    placeOrderBloc.add(
      GetIndexStock(
        indexList: [listMarketModel[0].marketCode],
      ),
    );
    if (widget.orderType != null) {
      print(" widget.orderType: " + widget.orderType.toString());
    } else {
      print(" widget.orderType: rỗng");
    }
    if (widget.market != null &&
        widget.market != "" &&
        widget.orderType != null &&
        widget.orderType != "") {
      int indexStock = getStockWithName(widget.market!);
      for (int i = 0; i < listMarketModel[indexStock].orderType.length; i++) {
        print("_getPrice orderType: " +
            listMarketModel[indexStock].orderType[i].name +
            " vs " +
            widget.orderType.toString());
        if (listMarketModel[indexStock].orderType[i].name == widget.orderType) {
          setState(() {
            selectOrder = i;
          });
        }
      }
    }
    print("_getPrice: " + select.toString());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print("selectAccout: " + selectAccout);
    return WillPopScope(
      onWillPop: () async {
        if (widget.stockOrderType != StockOrderType.REPAIRSELL ||
            widget.stockOrderType != StockOrderType.REPAIRBUY) {
          Navigator.pop(context);
        } else {
          return await Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                  builder: (context) => NavigatorScreen(
                        selectIndex: 2,
                      )),
              (route) => false);
        }

        return await false;
      },
      child: BlocListener<PlaceOrderBloc, PlaceOrderState>(
        bloc: placeOrderBloc,
        listener: (context, state) {
          if (state is GetAllFailure) {
            if (state.retcode == null) {
              ShowToarCustom().showError(state.message ?? "");
            } else {
              ShowToarCustom()
                  .showError("Error: " + getCodeECS(int.parse(state.retcode!)));
            }
          } else if (state is GetStarted) {
          } else if (state is GetAllDone) {
            setState(() {
              cashBalanceRespone = state.cashBalanceRespone;
              stockInformationResponse = state.stockInformationResponse;
              priceboardItemModel = state.priceboardItemModel;
              stockBalanceResponse = state.stockBalanceResponse;
            });
          } else if (state is GetStockInformationDone) {
            /*stockInformationResponse = state.stockInformationResponse;
            priceboardItemModel = state.priceboardItemModel;*/ //Hien commented: 22/Aug/2025
          } else if (state is GetCashBalanceDone) {
            print("GetCashBalanceDone1");
            setState(() {
              cashBalanceRespone = state.cashBalanceRespone;
            });
          }
          // else if (state is PlaceOrderInitial) {}
        },
        child: BlocBuilder<PlaceOrderBloc, PlaceOrderState>(
            bloc: placeOrderBloc,
            builder: (BuildContext context, PlaceOrderState state) {
              return PlaceOrderScreen(
                accountNo: widget.accountNo ?? "1233421",
                placeOrderBloc: placeOrderBloc,
                stockOrderType: widget.stockOrderType ?? StockOrderType.BUY,
                id: widget.id ?? 0,
                market: widget.market ?? "",
                orderType: widget.orderType ?? "",
                select: selectOrder,                              
                volumn: widget.volumn ?? 0,
                price: widget.priorClose ?? 0,
                stockSymbol: widget.stockSymbol ?? "",
                // stockBalanceResponse: stockBalanceResponse,
                priceboardItemModel: priceboardItemModel,
                cashBalanceRespone: cashBalanceRespone,
                stockInformationResponse: stockInformationResponse,
              );
            }),
      ),
    );
  }

  @override
  void dispose() {
    selectPartTime = 0;
    // placeOrderBloc.emit(PlaceOrderInitial());
    super.dispose();
  }
}
