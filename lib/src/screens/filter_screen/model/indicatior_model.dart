import 'package:easy_localization/easy_localization.dart';
import 'package:msvn/translations/locate_keys.g.dart';

class IndicatiorModel {
  String text;
  bool select;

  IndicatiorModel({
    required this.text,
    required this.select,
  });
}

List<IndicatiorModel> listIndicatior = [
  IndicatiorModel(select: false, text: "RSI 7 Quá Bán"),
  IndicatiorModel(select: false, text: "Ba Chàng Lính Trắng"),
  IndicatiorModel(select: false, text: "RSI 14 Quá Bán"),
  IndicatiorModel(select: false, text: "MACD Cross"),
  IndicatiorModel(select: false, text: "Đường MA 5 vượt đường MA 10"),
  IndicatiorModel(select: false, text: "KDJ Quá Bán"),
];

List<IndicatiorModel> listFilterMarket = [
  IndicatiorModel(select: false, text: LocaleKeys.price.tr()),
  IndicatiorModel(select: false, text: "% " + LocaleKeys.statments.tr()),
  IndicatiorModel(select: false, text: LocaleKeys.capitalization.tr()),
];
List<IndicatiorModel> listFilterQuotes = [
  IndicatiorModel(select: false, text: LocaleKeys.floor.tr()),
  IndicatiorModel(select: false, text: LocaleKeys.branch.tr()),
];

List<IndicatiorModel> listFloor = [
  IndicatiorModel(text: "All", select: false),
  IndicatiorModel(text: "HNX", select: false),
  IndicatiorModel(text: "Hose", select: false),
  IndicatiorModel(text: "Upcom", select: false)
];
List<IndicatiorModel> listBranch = [
  IndicatiorModel(text: "All", select: false),
  IndicatiorModel(text: "Bán lẻ", select: false),
  IndicatiorModel(text: "Bảo hiểm", select: false),
  IndicatiorModel(text: "Bất động sản", select: false),
  IndicatiorModel(text: "Công nghệ thông tin", select: false),
  IndicatiorModel(text: "Du lịch và giải trí", select: false),
  IndicatiorModel(text: "Dược phẩm", select: false),
  IndicatiorModel(text: "Dầu khí", select: false),
  IndicatiorModel(text: "Dịch vụ tài chính", select: false),
  IndicatiorModel(text: "Khác", select: false),
];

setDefautListAL() {
  for (int i = 0; i < listIndicatior.length; i++) {
    listIndicatior[i].select = false;
  }
  for (int i = 0; i < listFilterMarket.length; i++) {
    listFilterMarket[i].select = false;
  }
  for (int i = 0; i < listFilterQuotes.length; i++) {
    listFilterQuotes[i].select = false;
  }
  for (int i = 0; i < listFloor.length; i++) {
    listFloor[i].select = false;
  }
}

bool checkListALL() {
  for (int i = 0; i < listIndicatior.length; i++) {
    if (listIndicatior[i].select == true) {
      return true;
    }
  }
  for (int i = 0; i < listFilterMarket.length; i++) {
    if (listFilterMarket[i].select == true) {
      return true;
    }
  }
  for (int i = 0; i < listFilterQuotes.length; i++) {
    if (listFilterQuotes[i].select == true) {
      return true;
    }
  }
  for (int i = 0; i < listFloor.length; i++) {
    if (listFloor[i].select == true) {
      return true;
    }
  }
  return false;
}
