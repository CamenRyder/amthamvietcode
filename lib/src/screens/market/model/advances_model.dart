import 'dart:math';

import '../widgets/chart/spiline_chart.dart';

class AdvancesModel {
  num volum;
  num id;
  AdvancesModel({required this.volum, required this.id});
}

List<AdvancesModel> listAdvancesModel = [
  AdvancesModel(id: -5, volum: 35),
  AdvancesModel(id: -4, volum: 21),
  AdvancesModel(id: -3, volum: 22),
  AdvancesModel(id: -2, volum: 70),
  AdvancesModel(id: -1, volum: 80),
  AdvancesModel(id: 0, volum: 77),
  AdvancesModel(id: 1, volum: 51),
  AdvancesModel(id: 2, volum: 39),
  AdvancesModel(id: 3, volum: 16),
  AdvancesModel(id: 4, volum: 15),
  AdvancesModel(id: 5, volum: 22),
];

List<AdvancesModel> listAdvancesModel1 = [
  AdvancesModel(id: -5, volum: 70),
  AdvancesModel(id: -4, volum: 30),
  AdvancesModel(id: -3, volum: 10),
  AdvancesModel(id: -2, volum: 25),
  AdvancesModel(id: -1, volum: 32),
  AdvancesModel(id: 0, volum: 80),
  AdvancesModel(id: 1, volum: 50),
  AdvancesModel(id: 2, volum: 42),
  AdvancesModel(id: 3, volum: 90),
  AdvancesModel(id: 4, volum: 20),
  AdvancesModel(id: 5, volum: 74),
];

List<AdvancesModel> listAdvancesModel2 = [
  AdvancesModel(id: -5, volum: 39),
  AdvancesModel(id: -4, volum: 5),
  AdvancesModel(id: -3, volum: 35),
  AdvancesModel(id: -2, volum: 95),
  AdvancesModel(id: -1, volum: 102),
  AdvancesModel(id: 0, volum: 52),
  AdvancesModel(id: 1, volum: 64),
  AdvancesModel(id: 2, volum: 35),
  AdvancesModel(id: 3, volum: 32),
  AdvancesModel(id: 4, volum: 65),
  AdvancesModel(id: 5, volum: 49),
];
List<AdvancesModel> listAdvancesModel3 = [
  AdvancesModel(id: -5, volum: 75),
  AdvancesModel(id: -4, volum: 20),
  AdvancesModel(id: -3, volum: 22),
  AdvancesModel(id: -2, volum: 10),
  AdvancesModel(id: -1, volum: 63),
  AdvancesModel(id: 0, volum: 110),
  AdvancesModel(id: 1, volum: 23),
  AdvancesModel(id: 2, volum: 67),
  AdvancesModel(id: 3, volum: 20),
  AdvancesModel(id: 4, volum: 84),
  AdvancesModel(id: 5, volum: 20),
];
List<AdvancesModel> listAdvancesModel4 = [
  AdvancesModel(id: -5, volum: 14),
  AdvancesModel(id: -4, volum: 56),
  AdvancesModel(id: -3, volum: 80),
  AdvancesModel(id: -2, volum: 46),
  AdvancesModel(id: -1, volum: 9),
  AdvancesModel(id: 0, volum: 63),
  AdvancesModel(id: 1, volum: 74),
  AdvancesModel(id: 2, volum: 52),
  AdvancesModel(id: 3, volum: 30),
  AdvancesModel(id: 4, volum: 21),
  AdvancesModel(id: 5, volum: 23),
];
List<AdvancesModel> listAdvancesModel5 = [
  AdvancesModel(id: -5, volum: 5),
  AdvancesModel(id: -4, volum: 10),
  AdvancesModel(id: -3, volum: 6),
  AdvancesModel(id: -2, volum: 80),
  AdvancesModel(id: -1, volum: 80),
  AdvancesModel(id: 0, volum: 74),
  AdvancesModel(id: 1, volum: 59),
  AdvancesModel(id: 2, volum: 59),
  AdvancesModel(id: 3, volum: 86),
  AdvancesModel(id: 4, volum: 25),
  AdvancesModel(id: 5, volum: 2),
];

List<SplineAreaData> getData() {
  print("getData: " + (Random().nextDouble() * 200).toString());
  List<SplineAreaData> alll = [
    SplineAreaData(
      year: DateTime(2023,3,23,9),
      y1: Random().nextDouble() * 200 - Random().nextDouble() * 200,
    ),
    SplineAreaData(
        year: DateTime(2023,3,23,10),
        y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
    SplineAreaData(
        year: DateTime(2023,3,23,11),
        y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
    SplineAreaData(
        year: DateTime(2023,3,23,12),
        y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
    SplineAreaData(
        year: DateTime(2023,3,23,12,30),
        y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
    SplineAreaData(
        year: DateTime(2023,3,23,13),
        y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
    SplineAreaData(
        year: DateTime(2023,3,23,13,30),
        y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
    SplineAreaData(
        year: DateTime(2023,3,23,14),
        y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
    SplineAreaData(
        year: DateTime(2023,3,23,14,30),
        y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
  ];
  return alll;
}
