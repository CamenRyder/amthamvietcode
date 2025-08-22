class StatusHistoryModel {
  DateTime? beginDate;
  DateTime? endDate;
  num? statusType;

  StatusHistoryModel({this.beginDate, this.endDate, this.statusType});

  StatusHistoryModel.fromJson(Map<String, dynamic> json) {
    beginDate = json['beginDate'];
    endDate = json['endDate'];
    statusType = json['statusType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['beginDate'] = this.beginDate;
    data['endDate'] = this.endDate;
    data['statusType'] = this.statusType;
    return data;
  }
}

DateTime fromDate = DateTime(
    DateTime.now().year, DateTime.now().month, DateTime.now().day - 91);
DateTime toDate = DateTime(
    DateTime.now().year, DateTime.now().month, DateTime.now().day - 1);

List<StatusHistoryModel> listStatusHistory = [
  StatusHistoryModel(beginDate: fromDate, endDate: toDate, statusType: -1)
];