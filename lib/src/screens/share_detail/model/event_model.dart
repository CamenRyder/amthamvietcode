class EventModel {
  int id;
  String title;
  DateTime date_publication;
  DateTime registration_deadline;
  DateTime effective_date;
  DateTime implementation_date;
  EventModel(
      {required this.id,
      required this.title,
      required this.date_publication,
      required this.registration_deadline,
      required this.effective_date,
      required this.implementation_date});
}

List<EventModel> listEventModel = [
  EventModel(
      id: 1,
      title: "Cổ tức bằng cổ phiếu/Cổ phiếu thưởng",
      date_publication: DateTime(2022, 10, 13),
      registration_deadline: DateTime(2022, 11, 13),
      effective_date: DateTime(2022, 12, 18),
      implementation_date: DateTime(2022, 12, 17)),
  EventModel(
      id: 1,
      title: "Cổ tức bằng cổ phiếu/Cổ phiếu thưởng",
      date_publication: DateTime(2022, 6, 13),
      registration_deadline: DateTime(2022, 7, 13),
      effective_date: DateTime(2022, 7, 18),
      implementation_date: DateTime(2022, 7, 17)),
  EventModel(
      id: 1,
      title: "Trả cổ tức tiền mặc",
      date_publication: DateTime(2022, 3, 12),
      registration_deadline: DateTime(2022, 4, 10),
      effective_date: DateTime(2022, 5, 15),
      implementation_date: DateTime(2022, 5, 16)),
  EventModel(
      id: 1,
      title: "Cổ tức bằng cổ phiếu/Cổ phiếu thưởng",
      date_publication: DateTime(2022, 11, 29),
      registration_deadline: DateTime(2022, 12, 1),
      effective_date: DateTime(2021, 12, 18),
      implementation_date: DateTime(2021, 12, 17)),
  EventModel(
      id: 1,
      title: "Đại hội Đồng Cổ đông",
      date_publication: DateTime(2021, 9, 25),
      registration_deadline: DateTime(2022, 11, 1),
      effective_date: DateTime(2021, 11, 20),
      implementation_date: DateTime(2021, 11, 21)),
];
