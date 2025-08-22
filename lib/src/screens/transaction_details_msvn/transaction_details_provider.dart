import 'package:flutter/src/widgets/framework.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/transaction_details_msvn/model/transaction_detail_model.dart';
import 'package:msvn/src/screens/transaction_details_msvn/transaction_details_screen.dart';
import 'package:shared/modules/advance_money/models/advance_sell_order_info_cash_response.dart';
import 'package:shared/globals.dart' as globals;

class TransactionDetailsProvider extends StatefulWidget {
  AdvanceMoneyBloc advanceMoneyBloc;
  List<String> tradeDate;
  bool isIpad;

  TransactionDetailsProvider(
      {super.key,
      required this.advanceMoneyBloc,
      required this.tradeDate,
      required this.isIpad});

  @override
  State<TransactionDetailsProvider> createState() =>
      _TransactionDetailsProviderState();
}

class _TransactionDetailsProviderState
    extends State<TransactionDetailsProvider> {
  List<TransactionDetailModel> _lis = [];
  convertModelTransactionDetail(
      AdvanceSellOrderInfoCashResponse? advanceSellOrderInfoCashResponse,
      bool start) {
    try {
      if (start) {
        setState(() {
          _lis = [];
        });
      }
      for (int i = 0;
          i < advanceSellOrderInfoCashResponse!.result!.length;
          i++) {
        AdvanceSellOrderInfoCashItem _advanceSell =
            advanceSellOrderInfoCashResponse.result![i];
        DateTime date = convertStringtoDateTime(_advanceSell.dealDate!)!;
        _lis.add(TransactionDetailModel(
            id: i,
            symbol: _advanceSell.symbol!,
            type: StockOrderType.SELL,
            volume: _advanceSell.volume!,
            date: date,
            orderStatus: _advanceSell.orderStatus!,
            value: _advanceSell.matchValue!,
            matchingVolume: _advanceSell.dealVolume!,
            matchingPrice: _advanceSell.dealPrice!,
            securitiesSalesTax: _advanceSell.sumComm! + _advanceSell.sumVAT!,
            select: false));
      }
    } catch (e) {
      _lis = [];
    }
    if (valueTradeDate < widget.tradeDate.length) {
      widget.advanceMoneyBloc.emit(AdvanceMoneyInitial());
      widget.advanceMoneyBloc.add(
        AdvanceMoneyGetSellOrderInfo(
          accountNo: globals.accountNo,
          tradeDate: widget.tradeDate[valueTradeDate],
          start: false,
          isBVSC: true,
        ),
      );
      setState(() {
        valueTradeDate++;
      });
    } else {
      widget.advanceMoneyBloc.emit(AdvanceMoneyInitial());
    }
  }

  bool isLoading = false;
  bool start = true;
  int valueTradeDate = 0;
  AdvanceSellOrderInfoCashResponse? advanceSellOrderInfoCashResponse;

  @override
  void initState() {
    setState(() {
      start = false;
    });
    print("trade date: " + widget.tradeDate.length.toString());
    if (widget.tradeDate.length > 0) {
      widget.advanceMoneyBloc.add(
        AdvanceMoneyGetSellOrderInfo(
          accountNo: globals.accountNo,
          tradeDate: widget.tradeDate[valueTradeDate],
          start: true,
          isBVSC: true,
        ),
      );
      setState(() {
        valueTradeDate++;
      });
    }
    // TODO: implement initState
    super.initState();
  }

  List<TransactionDetailModel> list = [
    TransactionDetailModel(
        id: 0,
        symbol: "ACB",
        type: StockOrderType.BUY,
        date: DateTime.now(),
        value: 5660000,
        volume: 9050000,
        matchingVolume: 8560000,
        matchingPrice: 540000,
        securitiesSalesTax: 5556666,
        orderStatus: "MA",
        select: false),
    TransactionDetailModel(
        id: 1,
        symbol: "VTV",
        type: StockOrderType.BUY,
        date: DateTime.now(),
        value: 5660000,
        volume: 9050000,
        matchingVolume: 8560000,
        matchingPrice: 540000,
        securitiesSalesTax: 5556666,
        orderStatus: "MA",
        select: false),
    TransactionDetailModel(
        id: 2,
        symbol: "CEO",
        type: StockOrderType.BUY,
        date: DateTime.now(),
        value: 5660000,
        volume: 9050000,
        matchingVolume: 8560000,
        matchingPrice: 540000,
        securitiesSalesTax: 5556666,
        orderStatus: "MA",
        select: false)
  ];
  @override
  Widget build(BuildContext context) {
    return BlocListener<AdvanceMoneyBloc, AdvanceMoneyState>(
        bloc: widget.advanceMoneyBloc,
        listener: (BuildContext context, AdvanceMoneyState state) {
          print("AdvanceMoneyState: " + state.toString());
          setState(() {
            isLoading = true;
          });

          if (state is AdvanceMoneyInitial) {
            setState(() {
              isLoading = false;
            });
          }
          if (state is AdvanceMoneyyGetSellOrderInfoDone) {
            setState(() {
              start = state.start;
              advanceSellOrderInfoCashResponse =
                  state.advanceSellOrderInfoCashResponse;
            });
            convertModelTransactionDetail(
                advanceSellOrderInfoCashResponse, start);
            widget.advanceMoneyBloc.emit(AdvanceMoneyInitial());
          }
          if (state is AdvanceMoneyLoading) {
            setState(() {
              isLoading = true;
            });
          }
        },
        child: TransactionDetailScreen(
          isIpad: widget.isIpad,
          isLoading: isLoading,
          listModelTransactionDetail: //list,
              valueTradeDate < widget.tradeDate.length ? [] : _lis,
        ));
  }
}
