import 'package:msvn/src/enums/stock_order_type.dart';

class TransactionDetailModel {
  num id;
  String symbol;
  StockOrderType type;
  DateTime date;
  num value;
  num volume;
  num matchingVolume;
  num matchingPrice;
  num securitiesSalesTax;
  String orderStatus;
  bool select;
  bool status;
  TransactionDetailModel(
      {required this.id,
      required this.symbol,
      required this.type,
      required this.date,
      required this.value,
      required this.volume,
      required this.matchingVolume,
      required this.matchingPrice,
      required this.securitiesSalesTax,
      required this.orderStatus,
      required this.select,
      this.status = true});
}
