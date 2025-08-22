import 'package:flutter/material.dart';
import 'package:msvn/src/enums/stock_order_type.dart';

class OrderConfirmationModel {
  String id;
  String symbol;
  String side;
  DateTime date;
  num volumn;
  num price;
  String channel;
  String market;
  bool select;
  bool check;
  bool scroll;
  Color colorSide;
  String transTime;
  OrderConfirmationModel(
      {required this.id,
      required this.symbol,
      required this.side,
      required this.date,
      required this.volumn,
      required this.price,
      required this.channel,
      required this.market,
      required this.select,
      required this.check,
      required this.scroll,
      required this.colorSide,
      required this.transTime});
}

List<OrderConfirmationModel> resetAllStatus(List<OrderConfirmationModel> lst) {
  for (int i = 0; i < lst.length; i++) {
    lst[i].select = false;
  }
  return lst;
}
