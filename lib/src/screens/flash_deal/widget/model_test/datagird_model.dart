import 'dart:math';

import 'package:msvn/src/custom_Datetime_picker.dart';
import 'package:msvn/src/screens/market/widgets/datagird/model_datagird.dart';

class DatagirdModel {
  String symbol;
  DateTime dateTime;
  num pricePersent;
  String recommendations;
  num maxProfit;
  num minLoss;
  num target;
  String investmentTime;

  DatagirdModel(
      {required this.symbol,
      required this.dateTime,
      required this.pricePersent,
      required this.recommendations,
      required this.maxProfit,
      required this.minLoss,
      required this.target,
      required this.investmentTime});
}

List<DatagirdModel> getDatagirdModeles(
  List<ModelDataGrid> list,
) {
  List<DatagirdModel> listDemo = [];
  int j = Random().nextInt(11);
  for (int i = 0; i < 6; i++) {
    int id = 11 - j + i;

    num price = Random().nextDouble() * 30;
    num change = 0;

    String isChange = "";
    change = (price * Random().nextDouble() * 7);
    isChange = "+" + (change / price).convertDoubleNumber();
    if (id < 12 && id >= 0) {
      listDemo.add(DatagirdModel(
          symbol: list[id].sympol,
          dateTime: DateTime(
              2022, Random().nextInt(11) + 1, Random().nextInt(11) + 1),
          pricePersent: Random().nextDouble() * 25,
          recommendations:
              (Random().nextInt(50) + Random().nextInt(11)).toString(),
          maxProfit: Random().nextDouble() * 30,
          minLoss: Random().nextDouble() * 30,
          target: Random().nextDouble() * 30,
          investmentTime: Random().nextInt(12).toString() + " tuần"));
    } else if (id >= 12) {
      print("change / price: " + (change / price).convertDoubleNumber());
      listDemo.add(DatagirdModel(
          symbol: list[id - 11].sympol,
          dateTime: DateTime(
              2022, Random().nextInt(11) + 1, Random().nextInt(11) + 1),
          pricePersent: Random().nextDouble() * 25,
          recommendations: (Random().nextInt(50) + Random().nextInt(11))
              .convertDoubleNumber(),
          maxProfit: Random().nextDouble() * 30,
          minLoss: Random().nextDouble() * 30,
          target: Random().nextDouble() * 30,
          investmentTime: Random().nextInt(12).toString() + " tuần"));
    } else {
      print("change / price: " + (change / price).convertDoubleNumber());
      listDemo.add(DatagirdModel(
          symbol: list[id + 11].sympol,
          dateTime: DateTime(
              2022, Random().nextInt(11) + 1, Random().nextInt(11) + 1),
          pricePersent: Random().nextDouble() * 25,
          recommendations: (Random().nextInt(50) + Random().nextInt(11))
              .convertDoubleNumber(),
          maxProfit: Random().nextDouble() * 30,
          minLoss: Random().nextDouble() * 30,
          target: Random().nextDouble() * 30,
          investmentTime: Random().nextInt(12).toString() + " tuần"));
    }
  }
  return listDemo;
}
