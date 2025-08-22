class RightInformationModel {
  String detail;
  String stockCode;
  String executeRate;
  num offeringPrice;
  DateTime rightDate;
  DateTime deadline;
  num holdingVol;
  num registerableVol;
  RightInformationModel({
    required this.detail,
    required this.stockCode,
    required this.executeRate,
    required this.offeringPrice,
    required this.rightDate,
    required this.deadline,
    required this.holdingVol,
    required this.registerableVol,
  });
}
