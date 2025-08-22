import 'package:flutter/material.dart';
import 'package:shared/socket_stockboard/model/stockboard_model.dart';

class ItemStockViewModel {
  String codeStockName; // mã cổ phiếu
  String nameStockName; // tên cổ phiếu
  int axisChartCrossAt; //  đường tham chiếu của mã cổ phiếu
  List<int> chartStockData; // dữ liệu đồ thị cổ phiếu
  int currentStockValue; // giá trị cổ phiếu hiện tại
  int changeStockValue; // giá trị thay đổi cổ phiếu
  double percentStockValueChange; // ty le thay đổi cổ phiếu
  int totalChangeValue;

  ItemStockViewModel({
    required this.codeStockName,
    required this.nameStockName,
    required this.axisChartCrossAt,
    required this.chartStockData,
    required this.currentStockValue,
    required this.changeStockValue,
    required this.percentStockValueChange,
    required this.totalChangeValue,
  });

  MaterialColor getColor() {
    if (changeStockValue > 0) {
      return Colors.green;
    } else if (changeStockValue < 0) {
      return Colors.red;
    } else {
      return Colors.orange;
    }
  }

  static List<ItemStockViewModel> toListFormDataModel(
      {required List<Stocks> stocks,
      required Map<String, String> mappingNameStock}) {
    List<ItemStockViewModel> result = [];
    for (int i = 0; i < stocks.length; i++) {
      var item = stocks[i];
      String codeStockName = item.s ?? "";
      int axisChartCrossAt = item.r ?? 0;
      int currentStockValue = item.p ?? 0;
      int changeStockValue = item.l ?? 0;
      double percentStockValueChange = item.e ?? 0.0;
      int totalChangeValue = item.u ?? 0;
      ItemStockViewModel model = ItemStockViewModel(
          // dùng chung view model vố snapshot stock bên ngoài market tab.
          codeStockName: codeStockName,
          nameStockName: getBankName(mappingNameStock[codeStockName] ?? ""),
          axisChartCrossAt: axisChartCrossAt,
          chartStockData: [],
          totalChangeValue: totalChangeValue,
          currentStockValue: currentStockValue,
          changeStockValue: changeStockValue,
          percentStockValueChange: percentStockValueChange);
      result.add(model);
    }
    return result;
  }

  static String getBankName(String data, {bool isEn = false}) {
    if (data.isEmpty) return "";

    // Tách chuỗi theo dấu |
    final parts = data.split('|');

    // Đảm bảo chuỗi có đủ phần tử
    if (parts.length < 4) return "";

    // Chọn vị trí theo ngôn ngữ
    return isEn ? parts[3].trim() : parts[2].trim();
  }

  static String formatCurrencyHandler(int value) {
    try {
      int absValue = value.abs(); // Luôn lấy giá trị dương

      String raw = absValue.toString();

      final buffer = StringBuffer();
      int count = 0;

      // Duyệt ngược và thêm dấu '.'
      for (int i = raw.length - 1; i >= 0; i--) {
        buffer.write(raw[i]);
        count++;
        if (count % 3 == 0 && i != 0) {
          buffer.write('.');
        }
      }

      return buffer.toString().split('').reversed.join('');
    } catch (e) {
      return '0';
    }
  }

  static String formatNumber(num? value) {
    try {
      if (value == null) return "0M";

      if (value >= 1e9) {
        // Làm tròn theo 0.5B
        double rounded = (value / 1e9 * 2).round() / 2;
        return _trimTrailingZero(rounded) + "B";
      } else if (value >= 1e6) {
        // Làm tròn theo 0.5M
        double rounded = (value / 1e6 * 2).round() / 2;
        return _trimTrailingZero(rounded) + "M";
      } else if (value >= 1e3) {
        // Làm tròn theo 0.5K
        double rounded = (value / 1e3 * 2).round() / 2;
        return _trimTrailingZero(rounded) + "k";
      } else {
        return value.toString();
      }
    } catch (e) {
      return "0M";
    }
  }

  static String _trimTrailingZero(double value) {
    String text = value.toStringAsFixed(1);
    if (text.endsWith('.0')) {
      return text.substring(0, text.length - 2);
    }
    return text;
  }

  String getStringPercentChange() {
    if (percentStockValueChange > 0) {
      return "+${percentStockValueChange.toStringAsFixed(2)}%";
    } else if (percentStockValueChange < 0) {
      return "${percentStockValueChange.toStringAsFixed(2)}%";
    } else {
      return "${percentStockValueChange.toStringAsFixed(2)}%";
    }
  }
}
