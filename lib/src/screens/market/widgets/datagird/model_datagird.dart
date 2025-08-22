import 'dart:math';

import 'package:msvn/main.dart';

class ModelDataGrid {
  String sympol;
  String nameCompany;
  num price;
  num change;
  num val;
  num vol;
  String isChange;
  ModelDataGrid(
      {required this.sympol,
      required this.nameCompany,
      required this.change,
      required this.price,
      required this.val,
      required this.vol,
      required this.isChange});
}

List<ModelDataGrid> getTopModelDataGrid(
    List<ModelDataGrid> list, bool isIncreases) {
  List<ModelDataGrid> listDemo = [];
  int j = Random().nextInt(11);
  for (int i = 0; i < 6; i++) {
    int id = 11 - j + i;

    num price = Random().nextDouble() * 30;
    num change = 0;
    num vol = 0;
    num val = 0;
    String isChange = "";
    if (isIncreases) {
      change = (price * Random().nextDouble() * 7);
      isChange = "+" + (change / price).convertDoubleNumber();
      val = (Random().nextInt(99999) + 800) * (Random().nextInt(99999) + 800);
      vol = (Random().nextInt(99999) + 1100) * (Random().nextInt(99999) + 1100);
    } else {
      change = (price * Random().nextDouble() * 7) * -1;
      isChange = (change / price).convertDoubleNumber();
      val = (Random().nextInt(99999) + 800) * (Random().nextInt(99999) + 800);
      vol = (Random().nextInt(99999) + 1100) * (Random().nextInt(99999) + 1100);
    }
    if (id < 12 && id >= 0) {
      listDemo.add(ModelDataGrid(
          sympol: list[id].sympol,
          nameCompany: list[id].nameCompany,
          change: change,
          price: price,
          val: val,
          vol: vol,
          isChange: isChange));
    } else if (id >= 12) {
      listDemo.add(ModelDataGrid(
          sympol: list[id - 11].sympol,
          nameCompany: list[id - 11].nameCompany,
          change: change,
          price: price,
          val: val,
          vol: vol,
          isChange: isChange));
    } else {
      listDemo.add(ModelDataGrid(
          sympol: list[id + 11].sympol,
          nameCompany: list[id + 11].nameCompany,
          change: change,
          price: price,
          val: val,
          vol: vol,
          isChange: isChange));
    }
  }
  return listDemo;
}

List<ModelDataGrid> getRandomModelDataGrid(
    List<ModelDataGrid> list, bool isIncreases) {
  List<ModelDataGrid> listDemo = [];
  int j = Random().nextInt(11);
  for (int i = 0; i < 6; i++) {
    int id = 11 - j + i;

    num price = Random().nextDouble() * 30;
    num change = 0;
    num vol = 0;
    num val = 0;
    num isChange = 0;
    change = (price * Random().nextDouble() * 7) -
        (price * Random().nextDouble() * 7);
    isChange = (change / price);
    val = (Random().nextInt(99999) + 800) * (Random().nextInt(99999) + 800);
    vol = (Random().nextInt(99999) + 1100) * (Random().nextInt(99999) + 1100);
    if (id < 12 && id >= 0) {
      listDemo.add(ModelDataGrid(
          sympol: list[id].sympol,
          nameCompany: list[id].nameCompany,
          change: change,
          price: price,
          val: val,
          vol: vol,
          isChange: isChange.toString()));
    } else if (id >= 12) {
      listDemo.add(ModelDataGrid(
          sympol: list[id - 11].sympol,
          nameCompany: list[id - 11].nameCompany,
          change: change,
          price: price,
          val: val,
          vol: vol,
          isChange: isChange.toString()));
    } else {
      listDemo.add(ModelDataGrid(
          sympol: list[id + 11].sympol,
          nameCompany: list[id + 11].nameCompany,
          change: change,
          price: price,
          val: val,
          vol: vol,
          isChange: isChange.toString()));
    }
  }
  return listDemo;
}

List<ModelDataGrid> listTopIncreasesmodel = [
  ModelDataGrid(
      sympol: "ST8",
      nameCompany: "Sieu Thanh JSC",
      price: 7.70,
      change: 0.9,
      val: 9,
      vol: 10,
      isChange: "+6.94"),
  ModelDataGrid(
      sympol: "ABT",
      nameCompany: "Bentre Aquaproduct Import AnCom nha con",
      price: 35.90,
      change: 1.0,
      val: 9,
      vol: 10,
      isChange: "+6.85"),
  ModelDataGrid(
      sympol: "PMG",
      nameCompany: "Petro Center Corporatin",
      price: 12.5,
      change: 1.2,
      val: 9,
      vol: 10,
      isChange: "+5.93"),
  ModelDataGrid(
      sympol: "Sill",
      nameCompany: "Saigon Water Infrastructure information",
      price: 13.95,
      change: 2.0,
      val: 9,
      vol: 10,
      isChange: "+4.93"),
  ModelDataGrid(
      sympol: "CMV",
      nameCompany: "Cam Mau Trading Jsc",
      price: 9.0,
      change: 6.94,
      val: 9,
      vol: 10,
      isChange: "+4.29"),
  ModelDataGrid(
      sympol: "APG",
      nameCompany: "CTCP Chứng khoán APG",
      price: 7.70,
      change: 0.9,
      val: 9,
      vol: 10,
      isChange: "+6.94"),
  ModelDataGrid(
      sympol: "DXG",
      nameCompany: "CTCP Tập đoàn Đất Xanh ",
      price: 7.70,
      change: 0.9,
      val: 9,
      vol: 10,
      isChange: "+6.94"),
  ModelDataGrid(
      sympol: "VPB",
      nameCompany: "Ngân hàng TMCP Việt Nam Thịnh Vượng",
      price: 7.70,
      change: 0.9,
      val: 9,
      vol: 10,
      isChange: "+6.94"),
  ModelDataGrid(
      sympol: "PDR",
      nameCompany: "CTCP Phát triển Bất động sản Phát Đạt",
      price: 7.70,
      change: 0.9,
      val: 9,
      vol: 10,
      isChange: "+6.94"),
  ModelDataGrid(
      sympol: "DCM",
      nameCompany: "CTCP Phân bón Dầu khí Cà Mau",
      price: 7.70,
      change: 0.9,
      val: 9,
      vol: 10,
      isChange: "+6.94"),
  ModelDataGrid(
      sympol: "AAA",
      nameCompany: "CTCP Nhựa An Phát Xanh",
      price: 7.70,
      change: 0.9,
      val: 9,
      vol: 10,
      isChange: "+6.94"),
  ModelDataGrid(
      sympol: "VNE",
      nameCompany: "Tổng CTCP Xây dựng điện Việt Nam",
      price: 7.70,
      change: 0.9,
      val: 9,
      vol: 10,
      isChange: "+6.94"),
];

// List<ModelDataGrid> listTopDecreasemodel = [
//   ModelDataGrid(
//       sympol: "ST8",
//       nameCompany: "Sieu Thanh JSC",
//       price: Random().nextDouble() * 40,
//       change: -1 * Random().nextDouble() * 7,
//       isChange: "+6.94"),
//   ModelDataGrid(
//       sympol: "ABT",
//       nameCompany: "Bentre Aquaproduct Import AnCom nha con",
//       price: 35.90,
//       change: 1.0,
//       isChange: "+6.85"),
//   ModelDataGrid(
//       sympol: "PMG",
//       nameCompany: "Petro Center Corporatin",
//       price: 12.5,
//       change: 1.2,
//       isChange: "+5.93"),
//   ModelDataGrid(
//       sympol: "Sill",
//       nameCompany: "Saigon Water Infrastructure information",
//       price: 13.95,
//       change: 2.0,
//       isChange: "+4.93"),
//   ModelDataGrid(
//       sympol: "CMV",
//       nameCompany: "Cam Mau Trading Jsc",
//       price: 9.0,
//       change: 6.94,
//       isChange: "+4.29"),
// ];
