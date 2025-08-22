import 'package:flutter/material.dart';

class FilterModel {
  String name;

  List<String> listFloor;
  List<String> listBranch;
  RangeValues? price;
  RangeValues? transactionRatio;
  RangeValues? capitalization;
  RangeValues? PE;
  RangeValues? changeRatio;
  RangeValues? volumn;
  RangeValues? dividend;
  RangeValues? ROE;
  RangeValues? dividendRatio;
  RangeValues? ROA;
  RangeValues? EPS;
  RangeValues? PB;
  bool MACD;
  bool KDJ;
  bool RSI14;
  bool RSI7;
  bool M5M10;
  bool three_white_soldiers;

  FilterModel({
    required this.name,
    required this.listFloor,
    required this.listBranch,
    this.price,
    this.transactionRatio,
    this.capitalization,
    this.PE,
    this.changeRatio,
    this.volumn,
    this.dividend,
    this.ROE,
    this.dividendRatio,
    this.ROA,
    this.EPS,
    this.PB,
    this.MACD = false,
    this.KDJ = false,
    this.RSI14 = false,
    this.RSI7 = false,
    this.M5M10 = false,
    this.three_white_soldiers = false,
  });
}

List<FilterModel> listFilterModels = [];
