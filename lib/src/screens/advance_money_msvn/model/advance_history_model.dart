class AdvanceHistoryModel {
  num id;
  String text;
  num price;
  String advanceDate;
  String dueDate;
  String tradeDate;
  num advanceFEE;
  num status;
  num nETAdvance;
  AdvanceHistoryModel(
      {required this.id,
      required this.text,
      required this.price,
      required this.advanceDate,
      required this.dueDate,
      required this.tradeDate,
      required this.advanceFEE,
      required this.nETAdvance,
      required this.status});
}
