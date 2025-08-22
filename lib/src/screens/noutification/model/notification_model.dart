class NotificationModel {
  num id;
  String title;
  String content;
  DateTime dateTime;
  String? image;
  bool viewed;
  NotificationModel(
      {required this.id,
      required this.title,
      required this.content,
      required this.dateTime,
      this.image,
      this.viewed = false});
}

List<NotificationModel> listNotification = [
  NotificationModel(
    id: 1,
    title: "Thông báo bảo trì",
    content:
        "Từ 17:00 ngày 31/12/2022 tới 22:00 ngày 1/1/2023, KIS VN sẽ tiến hành bảo trì hệ thống. Quý khách vui lòng thực hiện các giao dịch sau thời gian nêu trên.",
    dateTime: DateTime.now(),
    image: null,
  ),
  NotificationModel(
    id: 2,
    title: "Thay đổi lãi suất ký quỹ",
    content:
        """KISVN gửi tới bạn danh sách mã chứng khoán dự đoán có nhiều tín hiệu tích cực trong năm Quý Mão 2023.
      1.0 FPT- Giá mua tham khảo: 80.00
      2.0 POW- Giá mua tham khảo: 11.05
      3.0  VIC- Giá mua tham khảo: 87.60""",
    dateTime: DateTime.now(),
    image: null,
  ),
  NotificationModel(
    id: 3,
    title: "Thư chúc mừng năm mới",
    content:
        """KISVN gửi tới bạn danh sách mã chứng khoán dự đoán có nhiều tín hiệu tích cực trong năm Quý Mão 2023.
      1.0 FPT- Giá mua tham khảo: 80.00
      2.0 POW- Giá mua tham khảo: 11.05
      3.0  VIC- Giá mua tham khảo: 87.60""",
    dateTime: DateTime.now(),
    image:
        "https://cdn2.vectorstock.com/i/1000x1000/48/36/merry-christmas-and-happy-new-year-2023-greeting-vector-44034836.jpg",
  ),
];
List<NotificationModel> listRecommendations = [
  NotificationModel(
    id: 4,
    title: "Mã chứng khoán tâm điểm đầu năm",
    content:
        """MSVN gửi tới bạn danh sách mã chứng khoán dự đoán có nhiều tín hiệu tích cực trong năm Quý Mão 2023.
FPT- Giá mua tham khảo: 80.00
POW- Giá mua tham khảo: 11.05
VIC- Giá mua tham khảo: 87.60""",
    dateTime: DateTime.now(),
    image: null,
  ),
  NotificationModel(
    id: 5,
    title: "HPG chạm điểm mua",
    content: """Cổ phiếu HPG đã giảm xuống 40.00, chạm điểm mua của tháng.""",
    dateTime: DateTime.now(),
    image: null,
  ),
  NotificationModel(
    id: 6,
    title: "Mã chứng khoán tâm điểm đầu năm",
    content:
        """MSVN gửi tới bạn danh sách mã chứng khoán dự đoán có nhiều tín hiệu tích cực trong năm Quý Mão 2023.
FPT- Giá mua tham khảo: 80.00
POW- Giá mua tham khảo: 11.05
VIC- Giá mua tham khảo: 87.60""",
    dateTime: DateTime.now(),
    image: null,
  ),
];

List<NotificationModel> listOrderMatchingNotice = [
  NotificationModel(
    id: 1,
    title: "Khớp bán",
    content: "SBT số lượng 7 cổ phiếu, giá 23.45",
    dateTime: DateTime.now(),
    image: null,
  ),
  NotificationModel(
    id: 2,
    title: "Khớp bán",
    content: """HPG số lượng 1,000 cổ phiếu, giá 13.26 """,
    dateTime: DateTime.now(),
    image: null,
  ),
  NotificationModel(
    id: 3,
    title: "Khớp mua",
    content: """AAA số lượng 500 cổ phiếu, giá 40.20""",
    dateTime: DateTime.now(),
    image: null,
  ),
];

List<NotificationModel> listPriceScene = [
  NotificationModel(
    id: 1,
    title: "Cảnh báo giá",
    content: "HPG giá 34.45 >30.45",
    dateTime: DateTime.now(),
    image: null,
  ),
  NotificationModel(
    id: 2,
    title: "Cảnh báo chỉ số",
    content: """VNIndex 1,044.64 > 1,000""",
    dateTime: DateTime.now(),
    image: null,
  ),
  NotificationModel(
    id: 3,
    title: "Cảnh báo chỉ số",
    content: """VN30 1,052.12 < 1,050""",
    dateTime: DateTime.now(),
    image: null,
  ),
];

viewAll() {
  for (int i = 0; i < listNotification.length; i++) {
    listNotification[i].viewed = true;
  }
  for (int i = 0; i < listRecommendations.length; i++) {
    listRecommendations[i].viewed = true;
  }
  for (int i = 0; i < listOrderMatchingNotice.length; i++) {
    listOrderMatchingNotice[i].viewed = true;
  }
  for (int i = 0; i < listPriceScene.length; i++) {
    listPriceScene[i].viewed = true;
  }
}
