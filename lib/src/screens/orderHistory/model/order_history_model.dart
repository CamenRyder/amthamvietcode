class OrderHistoryModel {
  String type;
  String action;
  String status;
  String order;
  OrderHistoryModel({required this.action, required this.order,
      required this.status,required this.type});
}

List<OrderHistoryModel> data = [
  OrderHistoryModel(
      type: "SSI", action: "Mua", status: "Hết hiệu lực", order: "23,000x60.3"),
  OrderHistoryModel(
      type: "SSI", action: "Mua", status: "Đã hủy", order: "23,000x60.3"),
  OrderHistoryModel(
      type: "SSI", action: "Mua", status: "Đã hủy", order: "23,000x60.3"),
];
