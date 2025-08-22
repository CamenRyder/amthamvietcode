import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/price_register/sub_screen/notification_price_history.dart';
import 'package:msvn/src/screens/price_register/sub_screen/notification_price_register.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:shared/modules/index_getIndex/bloc/index_getIndexes/index_getIndexes_bloc_public.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_event.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_state.dart';
import 'package:shared/modules/place_order/model/cash_balance_model.dart';
import 'package:shared/modules/place_order/model/stock_information_model.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

class PriceRegisterScreen extends StatefulWidget {
  String? stockSymbol;

  PriceRegisterScreen({
    super.key,
    this.stockSymbol
    });

  @override
  State<PriceRegisterScreen> createState() => _PriceRegisterScreenState();
}

class _PriceRegisterScreenState extends State<PriceRegisterScreen> {
  late PlaceOrderBloc placeOrderBloc;
  late IndexGetIndexesBloc indexesBloc;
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
        price: 0));

    indexesBloc = IndexGetIndexesController().indexesBloc;
    indexesBloc.emit(IndexGetIndexesInitial());
    
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              AutoSizeText(
                "Price Register",
                style: GlobalStyles.boldStyle.copyWith(
                  color: ColorConstants().white1MBKE,
                ),
              )
            ],
          ),
          bottom: TabBar(
            isScrollable: true,
            indicatorColor: const Color(0xFFFECF00),
            indicatorSize: TabBarIndicatorSize.label,
            labelStyle: GlobalStyles.boldStyle.copyWith(),
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 3.0, color: Color(0xFFFECF00)),
              insets: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            ),
            labelColor: const Color(0xFFFECF00),
            unselectedLabelColor: ColorConstants.grey6MBKED,
            tabs: <Widget>[
              Tab(
                text: "Cảnh báo",
              ),
              Tab(
                text: "Lịch sử thiết lập",
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            // NotificationPriceRegister(
            //   placeOrderBloc: placeOrderBloc,
            //   stockSymbol: widget.stockSymbol ?? "",
            // ),
            BlocListener<PlaceOrderBloc, PlaceOrderState> (
              bloc: placeOrderBloc,
              listener: (context, state) {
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
              child: BlocBuilder<PlaceOrderBloc, PlaceOrderState> (
                bloc: placeOrderBloc,
                builder: (BuildContext context, PlaceOrderState state) {
                 return NotificationPriceRegister(
                  accountNo: selectAccout,
                  placeOrderBloc: placeOrderBloc,
                  stockSymbol: widget.stockSymbol ?? "",
                  stockInformationResponse: stockInformationResponse,
                  priceboardItemModel: priceboardItemModel,
                  indexesBloc: indexesBloc
                ); 
                }
              )
            ),
            NotificationPriceHistory()
          ],
        ),
      ),
    );
  }
}