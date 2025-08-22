import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/asset/models/portfolio_model.dart';

class DemoModelChart {
  num value;
  num ratio;
  Color color;
  String title;
  DemoModelChart(
      {required this.title,
      required this.value,
      required this.ratio,
      required this.color});
}



List<DemoModelChart> listdemo = [
  DemoModelChart(
      title: LocaleKeys.equity.tr(),
      value: 766630000,
      ratio: 50,
      color: ColorConstants().equityColorChart),
  DemoModelChart(
      title: LocaleKeys.cash.tr(),
      value: 413880000,
      ratio: 30,
      color: ColorConstants().floorColor),
  DemoModelChart(
      title: LocaleKeys.receivables.tr(),
      value: 398000000,
      ratio: 15,
      color: ColorConstants().ceilingColor),
  DemoModelChart(
      title: LocaleKeys.dividends.tr(),
      value: 8000000,
      ratio: 5,
      color: ColorConstants().dividendsColorChart)
];
List<DemoModelChart> listdemo2 = [
  DemoModelChart(
      title: "SSI",
      value: 13456332,
      ratio: 50,
      color: ColorConstants().equityColorChart),
  DemoModelChart(
      title: "AAA",
      value: 3556325,
      ratio: 30,
      color: ColorConstants().floorColor),
  DemoModelChart(
      title: "CHPG2202",
      value: 14334252,
      ratio: 15,
      color: ColorConstants().ceilingColor),
  DemoModelChart(
      title: "CTG",
      value: 2000020,
      ratio: 5,
      color: ColorConstants().dividendsColorChart)
];
