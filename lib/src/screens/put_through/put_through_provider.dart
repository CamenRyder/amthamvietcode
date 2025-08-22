import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/navigator_screen.dart';
import 'package:msvn/src/screens/put_through/put_through_screen.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:shared/main.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';
import 'package:shared/modules/place_order/model/cash_balance_model.dart';
import 'package:shared/modules/place_order/model/stock_information_model.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

class PutThroughProvider extends StatefulWidget {
  String? stockSymbol;
  StockOrderType? index;
  double priorClose;
  double? volumn;
  int? id;
  String? market;
  PutThroughProvider(
      {super.key,
      this.stockSymbol,
      this.index = StockOrderType.BUY,
      this.volumn,
      this.id,
      this.market,
      required this.priorClose});

  @override
  State<PutThroughProvider> createState() => _PutThroughProviderState();
}

class _PutThroughProviderState extends State<PutThroughProvider> {
  late PlaceOrderBloc placeOrderBloc;
  CashBalanceRespone? cashBalanceRespone;
  StockInformationResponse? stockInformationResponse;
  PriceboardItemModel? priceboardItemModel;

  @override
  void initState() {
    // TODO: implement initState
    placeOrderBloc = PlaceOrderController().placeOrderBloc;
    placeOrderBloc.add(PlaceOrderGetAll(
        symbol: widget.stockSymbol ?? "",
        accountNo: selectAccout,
        price: widget.priorClose));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // print("selectAccout: " + selectAccout);

    return WillPopScope(
      onWillPop: () async {
        if (widget.index != StockOrderType.REPAIR) {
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
          // if (state is PlaceOrderInitial) {
          //   placeOrderBloc.add(PlaceOrderGetAll(
          //       symbol: widget.stockSymbol ?? "",
          //       accountNo: selectAccout,
          //       price: widget.priorClose));
          // }
          if (state is GetAllFailure) {
            // print("state11: " + state.toString());
            if (state.retcode == null) {
              ShowToarCustom().showError(state.message ?? "");
            } else {
              ShowToarCustom()
                  .showError("Error: " + getCodeECS(int.parse(state.retcode!)));
            }
          } else if (state is GetStarted) {
            // print("state11: " + state.toString());
            // cashBalanceRespone=null;stockInformationResponse=null;priceboardItemModel=null;

          } else if (state is GetAllDone) {
            // print("state11: " +
            //     state.cashBalanceRespone!.result!.purchasePower.toString());
            setState(() {});
            cashBalanceRespone = state.cashBalanceRespone;
            stockInformationResponse = state.stockInformationResponse;
            priceboardItemModel = state.priceboardItemModel;
          } else if (state is GetStockInformationDone) {
            // print("state11: " + state.toString());
            /*stockInformationResponse = state.stockInformationResponse;
            priceboardItemModel = state.priceboardItemModel;*/ //Hien commented: 22/Aug/2025
          } else if (state is GetCashBalanceDone) {
            cashBalanceRespone = state.cashBalanceRespone;
          }
        },
        child: BlocBuilder<PlaceOrderBloc, PlaceOrderState>(
            bloc: placeOrderBloc,
            builder: (BuildContext context, PlaceOrderState state) {
              // if (state is PlaceOrderInitial) {
              //   return Scaffold(
              //     body: Center(
              //       child: CircularProgressIndicator(
              //         color: ColorConstants().yellow2MBKE,
              //       ),
              //     ),
              //   );
              // }

              return PutThroughScreen(
                placeOrderBloc: placeOrderBloc,
                index: widget.index,
                id: widget.id,
                volumn: widget.volumn,
                price: widget.priorClose,
                stockSymbol: widget.stockSymbol ?? "",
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
