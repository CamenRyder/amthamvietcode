import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/snapshot_index/model/snapshot_index_model.dart';
import 'package:syncfusion_flutter_charts/sparkcharts.dart';

// ignore: must_be_immutable
class MarketCardWidget extends StatelessWidget {
  final SnapshotIndexModel data;
  final int index;

  Color colorPrimaryIndex = Colors.orange;
  Color colorAxisCrossAt = Colors.orange;

  MarketCardWidget({super.key, required this.data, required this.index});
  final List<Color> colors = [Colors.red, Colors.orange, Colors.green];

  @override
  Widget build(BuildContext context) {
    var dataViewModel = dataSnapshotIndexHandler(data, index);
    var width = GetSize().getWidth(context) / 3.8;
    var heightChart = GetSize().getHeight(context) / 25;
    var titleTextSize = GetSize().getWidth(context) / 30;
    var normalTextSize = GetSize().getWidth(context) / 32;
    return Container(
      width: width,
      margin: const EdgeInsets.only(right: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 15),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 5),
            child: Text(dataViewModel['title'],
                maxLines: 1,
                style: GlobalStyles.normalStyle.copyWith(
                    fontWeight: FontWeight.bold,
                    overflow: TextOverflow.ellipsis,
                    fontSize: titleTextSize,
                    color: ColorConstants().white1MBKE)),
          ),
          Text(dataViewModel['currentIndex'],
              style: GlobalStyles.normalStyle.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorPrimaryIndex,
                  fontSize: normalTextSize)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                  dataViewModel['isIndexMinus']
                      ? Icons.arrow_drop_down
                      : Icons.arrow_drop_up,
                  color: colorPrimaryIndex,
                  size: 14),
              Text(dataViewModel['indexChange'],
                  style: GlobalStyles.normalStyle.copyWith(
                      fontSize: normalTextSize,
                      fontWeight: FontWeight.normal,
                      color: colorPrimaryIndex)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: colorPrimaryIndex,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Text(dataViewModel['percentChange'],
                style: GlobalStyles.normalStyle.copyWith(
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                    fontSize: normalTextSize)),
          ),
          Spacer(),
          SizedBox(
              width: width - 5,
              height: heightChart - 2,
              child: SfSparkLineChart(
                axisCrossesAt: dataViewModel['axisChartCrossAt'],
                axisLineWidth: 1,
                axisLineColor: Colors.white54,
                axisLineDashArray: [
                  2,
                ],
                color: dataViewModel['colorAxisCrossAt'],
                marker: SparkChartMarker(
                    displayMode: SparkChartMarkerDisplayMode.none),
                labelDisplayMode: SparkChartLabelDisplayMode.none,
                data: dataViewModel['itemChart'],
              )),
          SizedBox(
            height: 7,
          )
        ],
      ),
    );
  }

  // Sort data chart by index || do not repair this list
  //  [ "VNINDEX",   "VN30", "HNXUpcomIndex", "HNXIndex", "HNX30",],
  List<int> dataChartHandler(int indexName, SnapshotIndexModel data) {
    List<int> defaultDataChart = <int>[
      10850,
      10850,
      10850,
    ];
    List<int> tempDataChart = [];
    if (indexName == 0) {
      tempDataChart = data.charts?.vNINDEX?.o ?? defaultDataChart;
    } else if (indexName == 1) {
      tempDataChart = data.charts?.vN30?.o ?? defaultDataChart;
    } else if (indexName == 2) {
      tempDataChart = data.charts?.hNXUpcomIndex?.o ?? defaultDataChart;
    } else if (indexName == 3) {
      tempDataChart = data.charts?.hNXIndex?.o ?? defaultDataChart;
    } else if (indexName == 4) {
      tempDataChart = data.charts?.hNX30?.o ?? defaultDataChart;
    }
    return tempDataChart.isEmpty ? defaultDataChart : tempDataChart;
  }

  // handler data view model
  dataSnapshotIndexHandler(SnapshotIndexModel data, int index) {
    String title = ""; // tên mã cổ phiếu
    String currentIndex = ""; // điểm cổ phiếu hiện tại
    String indexChange = ""; // giá trị thay đổi
    String percentChange = ""; // phần trăm thay đổi
    title = data.indexes?[index].s ?? '';
    currentIndex = formatCurrencyHandler(data.indexes?[index].p ?? 0);
    indexChange = formatCurrencyHandler(data.indexes?[index].l ?? 0);
    percentChange = "+${data.indexes?[index].e ?? 0}%";
    if (data.indexes![index].e! < 0.0) {
      colorPrimaryIndex = colors[0];
      percentChange = "${data.indexes?[index].e ?? 0}%";
      colorAxisCrossAt = colors[0];
    } else if (data.indexes![index].e! > 0.0) {
      colorPrimaryIndex = colors[2];
      colorAxisCrossAt = colors[2];
    } else {
      colorPrimaryIndex = colors[1];
      colorAxisCrossAt = const Color(
          0xFF1A1A1A); // will be replace by background night/dark mode
    }

    List<int> itemChart = dataChartHandler(index, data);
    double defaultAxisCrossAt = 10750; // default axiss cross chart
    double chartAxisCross =
        (double.tryParse("${data.indexes?[index].r}") ?? defaultAxisCrossAt);
    chartAxisCross = chartAxisCross == 0.0 || itemChart.length < 4
        ? defaultAxisCrossAt
        : chartAxisCross;

    return {
      "title": title,
      "currentIndex": currentIndex,
      "indexChange": indexChange,
      "percentChange": percentChange,
      "isIndexMinus": data.indexes![index].e! < 0.0,
      "colorAxisCrossAt": colorAxisCrossAt,
      "itemChart": itemChart,
      "axisChartCrossAt": chartAxisCross
    };
  }
}

String formatCurrencyHandler(int value) {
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
