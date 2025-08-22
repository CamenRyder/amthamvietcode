class StatementMoneyModel {
  num id;
  String title;
  num money;
  String date;
  bool status;
  StatementMoneyModel(
      {required this.id,
      required this.title,
      required this.money,
      required this.date,
      this.status = true});
}
