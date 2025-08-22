class StatementStockFullModel {
  num opening;
  num close;
  String symbol;
  List<StatementStockModel> listStatementStock;

  StatementStockFullModel({
    required this.opening,
    required this.close,
    required this.symbol,
    required this.listStatementStock,
  });
}

class StatementStockModel {
  num id;
  String symbol;
  num profit;
  num openingQtty;
  num endQtt;
  DateTime date;
  String remark;
  bool status;
  StatementStockModel(
      {required this.id,
      required this.symbol,
      required this.profit,
      required this.openingQtty,
      required this.endQtt,
      required this.date,
      required this.remark,
      this.status = true});
}
